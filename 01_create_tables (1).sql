-- ============================================================
-- Schema i tabela dla danych z taśmy produkcyjnej Daimler
-- Źródło: CSV ; separator, BOM UTF-8, ~371 kolumn
-- Wszystkie identyfikatory otoczone cudzysłowem ("identifier")
-- zgodnie ze standardem PostgreSQL – pełna ochrona przed
-- kolizją z reserved words i przyszłymi zmianami standardu.
-- ============================================================

CREATE SCHEMA IF NOT EXISTS "production";

CREATE TABLE IF NOT EXISTS "production"."daimler_process_log" (

    -- Klucz surogatowy
    "id"            BIGSERIAL PRIMARY KEY,

    -- Metadane ładowania
    "source_file"   VARCHAR(255) NOT NULL,  -- nazwa pliku CSV
    "loaded_at"     TIMESTAMPTZ  NOT NULL DEFAULT now(),

    -- ---- Kolumny z pliku CSV ----
    "date_time"                                                      TIMESTAMP NOT NULL,  -- Date-Time
    "detail_id"                                                      VARCHAR(20),  -- 0-Detail ID
    "mlf"                                                      SMALLINT,  -- 1-MLF
    "cavity"                                                      SMALLINT,  -- 2-Cavity
    "temp_at_loading_sp_c"                                                      SMALLINT,  -- 3-Temp at loading - SP, °C
    "temp_at_loading_pv_c"                                                      NUMERIC(8,2),  -- 4-Temp at loading - PV, °C
    "temp_at_loading_ll_c"                                                      SMALLINT,  -- 5-Temp at loading - LL, °C
    "temp_at_loading_ul_c"                                                      SMALLINT,  -- 6-Temp at loading - UL, °C
    "temp_at_loading_status_c"                                                      VARCHAR(20),  -- 7-Temp at loading - Status, °C
    "temp_at_unloading_sp_c"                                                      SMALLINT,  -- 8-Temp at Unloading - SP, °C
    "temp_at_unloading_pv_c"                                                      NUMERIC(8,2),  -- 9-Temp at Unloading - PV, °C
    "temp_at_unloading_ll_c"                                                      SMALLINT,  -- 10-Temp at Unloading - LL, °C
    "temp_at_unloading_ul_c"                                                      SMALLINT,  -- 11-Temp at Unloading - UL, °C
    "temp_at_unloading_status_c"                                                      VARCHAR(20),  -- 12-Temp at Unloading - Status, °C
    "temp_60s_pv_c"                                                      NUMERIC(8,2),  -- 13-Temp 60s - PV, °C
    "temp_30s_pv_c"                                                      NUMERIC(8,2),  -- 14-Temp 30s  - PV, °C
    "dewpoint_load_sp_c"                                                      SMALLINT,  -- 15-Dewpoint - load - SP, °C
    "dewpoint_load_pv_c"                                                      NUMERIC(8,2),  -- 16-Dewpoint - load - PV, °C
    "dewpoint_load_lower_c"                                                      SMALLINT,  -- 17-Dewpoint - load - Lower, °C
    "dewpoint_load_upper_c"                                                      SMALLINT,  -- 18-Dewpoint - load - Upper, °C
    "dewpoint_load_status_c"                                                      VARCHAR(20),  -- 19-Dewpoint - load - Status, °C
    "dewpoint_unload_sp_c"                                                      SMALLINT,  -- 20-Dewpoint - unload - SP, °C
    "dewpoint_unload_pv_c"                                                      NUMERIC(8,2),  -- 21-Dewpoint - unload - PV, °C
    "dewpoint_unload_lower_c"                                                      SMALLINT,  -- 22-Dewpoint - unload - Lower, °C
    "dewpoint_unload_upper_c"                                                      SMALLINT,  -- 23-Dewpoint - unload - Upper, °C
    "dewpoint_unload_status_c"                                                      VARCHAR(20),  -- 24-Dewpoint - unload - Status, °C
    "dewpoint_60s_pv_c"                                                      NUMERIC(8,2),  -- 25-Dewpoint 60s - PV, °C
    "dewpoint_30s_pv_c"                                                      NUMERIC(8,2),  -- 26-Dewpoint 30s  - PV, °C
    "dewpoint_custom_time_sec"                                                      SMALLINT,  -- 27-Dewpoint Custom Time, Sec
    "dewpoint_custom_time_sp_c"                                                      SMALLINT,  -- 28-Dewpoint Custom Time - SP, °C
    "dewpoint_custom_time_pv_c"                                                      NUMERIC(8,2),  -- 29-Dewpoint Custom Time - PV, °C
    "dewpoint_custom_time_ll_c"                                                      SMALLINT,  -- 30-Dewpoint Custom Time - LL, °C
    "dewpoint_custom_time_ul_c"                                                      SMALLINT,  -- 31-Dewpoint Custom Time - UL, °C
    "dewpoint_custom_time_status"                                                      VARCHAR(20),  -- 32-Dewpoint Custom Time - Status
    "soak_time_sp_s"                                                      SMALLINT,  -- 33-Soak time SP, s
    "soak_time_pv_s"                                                      SMALLINT,  -- 34-Soak time PV, s
    "soak_time_ll_s"                                                      SMALLINT,  -- 35-Soak time LL, s
    "soak_time_ul_s"                                                      SMALLINT,  -- 36-Soak time UL, s
    "soak_time_status"                                                      TEXT,  -- 37-Soak time status
    "dry_air_cons_load_m"                                                      NUMERIC(8,2),  -- 38-Dry Air Cons. Load, m³
    "dry_air_cons_unoad_m"                                                      NUMERIC(8,2),  -- 39-Dry Air Cons. Unoad, m³
    "tb_number"                                                      NUMERIC(8,2),  -- 0-TB number
    "cavitynumber"                                                      NUMERIC(8,2),  -- 1-CavityNumber
    "heatzone_ul"                                                      NUMERIC(8,2),  -- 2-HeatZone UL
    "heatzone_uc"                                                      NUMERIC(8,2),  -- 3-HeatZone UC
    "heatzone_ur"                                                      NUMERIC(8,2),  -- 4-HeatZone UR
    "heatzone_ll"                                                      NUMERIC(8,2),  -- 5-HeatZone LL
    "heatzone_lc"                                                      NUMERIC(8,2),  -- 6-HeatZone LC
    "heatzone_lr"                                                      NUMERIC(8,2),  -- 7-HeatZone LR
    "temp_load_sp"                                                      NUMERIC(8,2),  -- 8-Temp @ load - SP
    "temp_load_ul_pv"                                                      NUMERIC(8,2),  -- 9-Temp @ load - UL PV
    "temp_load_uc_pv"                                                      NUMERIC(8,2),  -- 10-Temp @ load - UC PV
    "temp_load_ur_pv"                                                      NUMERIC(8,2),  -- 11-Temp @ load - UR PV
    "temp_load_ll_pv"                                                      NUMERIC(8,2),  -- 12-Temp @ load - LL PV
    "temp_load_lc_pv"                                                      NUMERIC(8,2),  -- 13-Temp @ load - LC PV
    "temp_load_lr_pv"                                                      NUMERIC(8,2),  -- 14-Temp @ load - LR PV
    "temp_load_ll"                                                      NUMERIC(8,2),  -- 15-Temp @ load - LL
    "temp_load_ul"                                                      NUMERIC(8,2),  -- 16-Temp @ load - UL
    "temp_load_status"                                                      VARCHAR(20),  -- 17-Temp @ load - Status
    "temp_unload_sp"                                                      NUMERIC(8,2),  -- 18-Temp @ unload - SP
    "temp_unload_ul_pv"                                                      NUMERIC(8,2),  -- 19-Temp @ unload - UL PV
    "temp_unload_uc_pv"                                                      NUMERIC(8,2),  -- 20-Temp @ unload - UC PV
    "temp_unload_ur_pv"                                                      NUMERIC(8,2),  -- 21-Temp @ unload - UR PV
    "temp_unload_ll_pv"                                                      NUMERIC(8,2),  -- 22-Temp @ unload - LL PV
    "temp_unload_lc_pv"                                                      NUMERIC(8,2),  -- 23-Temp @ unload - LC PV
    "temp_unload_lr_pv"                                                      NUMERIC(8,2),  -- 24-Temp @ unload - LR PV
    "temp_unload_ll"                                                      NUMERIC(8,2),  -- 25-Temp @ unload - LL
    "temp_unload_ul"                                                      NUMERIC(8,2),  -- 26-Temp @ unload - UL
    "temp_unload_status"                                                      VARCHAR(20),  -- 27-Temp @ unload - Status
    "temp_60s_before_end_ul_pv"                                                      NUMERIC(8,2),  -- 28-Temp 60s before end - UL PV
    "temp_60s_before_end_uc_pv"                                                      NUMERIC(8,2),  -- 29-Temp 60s before end - UC PV
    "temp_60s_before_end_ur_pv"                                                      NUMERIC(8,2),  -- 30-Temp 60s before end - UR PV
    "temp_60s_before_end_ll_pv"                                                      NUMERIC(8,2),  -- 31-Temp 60s before end - LL PV
    "temp_60s_before_end_lc_pv"                                                      NUMERIC(8,2),  -- 32-Temp 60s before end - LC PV
    "temp_60s_before_end_lr_pv"                                                      NUMERIC(8,2),  -- 33-Temp 60s before end - LR PV
    "temp_30s_before_end_ul_pv"                                                      NUMERIC(8,2),  -- 34-Temp 30s before end - UL PV
    "temp_30s_before_end_uc_pv"                                                      NUMERIC(8,2),  -- 35-Temp 30s before end - UC PV
    "temp_30s_before_end_ur_pv"                                                      NUMERIC(8,2),  -- 36-Temp 30s before end - UR PV
    "temp_30s_before_end_ll_pv"                                                      NUMERIC(8,2),  -- 37-Temp 30s before end - LL PV
    "temp_30s_before_end_lc_pv"                                                      NUMERIC(8,2),  -- 38-Temp 30s before end - LC PV
    "temp_30s_before_end_lr_pv"                                                      NUMERIC(8,2),  -- 39-Temp 30s before end - LR PV
    "coolingframe_uc1_tempin_pv"                                                      NUMERIC(8,2),  -- 40-CoolingFrame - UC1 - TempIn - PV
    "coolingframe_uc1_tempin_ll"                                                      NUMERIC(8,2),  -- 41-CoolingFrame - UC1 - TempIn - LL
    "coolingframe_uc1_tempin_ul"                                                      NUMERIC(8,2),  -- 42-CoolingFrame - UC1 - TempIn - UL
    "coolingframe_uc1_tempin_status"                                                      VARCHAR(20),  -- 43-CoolingFrame - UC1 - TempIn - Status
    "coolingframe_uc1_tempout_pv"                                                      NUMERIC(8,2),  -- 44-CoolingFrame - UC1 - TempOut - PV
    "coolingframe_uc1_tempout_ll"                                                      NUMERIC(8,2),  -- 45-CoolingFrame - UC1 - TempOut - LL
    "coolingframe_uc1_tempout_ul"                                                      NUMERIC(8,2),  -- 46-CoolingFrame - UC1 - TempOut - UL
    "coolingframe_uc1_tempout_status"                                                      VARCHAR(20),  -- 47-CoolingFrame - UC1 - TempOut - Status
    "coolingframe_uc1_flowout_pv"                                                      NUMERIC(8,2),  -- 48-CoolingFrame - UC1 - FlowOut - PV
    "coolingframe_uc1_flowout_ll"                                                      NUMERIC(8,2),  -- 49-CoolingFrame - UC1 - FlowOut - LL
    "coolingframe_uc1_flowout_ul"                                                      NUMERIC(8,2),  -- 50-CoolingFrame - UC1 - FlowOut - UL
    "coolingframe_uc1_flowout_status"                                                      VARCHAR(20),  -- 51-CoolingFrame - UC1 - FlowOut - Status
    "coolingframe_uc2_tempin_pv"                                                      NUMERIC(8,2),  -- 52-CoolingFrame - UC2 - TempIn - PV
    "coolingframe_uc2_tempin_ll"                                                      NUMERIC(8,2),  -- 53-CoolingFrame - UC2 - TempIn - LL
    "coolingframe_uc2_tempin_ul"                                                      NUMERIC(8,2),  -- 54-CoolingFrame - UC2 - TempIn - UL
    "coolingframe_uc2_tempin_status"                                                      VARCHAR(20),  -- 55-CoolingFrame - UC2 - TempIn - Status
    "coolingframe_uc2_tempout_pv"                                                      NUMERIC(8,2),  -- 56-CoolingFrame - UC2 - TempOut - PV
    "coolingframe_uc2_tempout_ll"                                                      NUMERIC(8,2),  -- 57-CoolingFrame - UC2 - TempOut - LL
    "coolingframe_uc2_tempout_ul"                                                      NUMERIC(8,2),  -- 58-CoolingFrame - UC2 - TempOut - UL
    "coolingframe_uc2_tempout_status"                                                      VARCHAR(20),  -- 59-CoolingFrame - UC2 - TempOut - Status
    "coolingframe_uc2_flowout_pv"                                                      NUMERIC(8,2),  -- 60-CoolingFrame - UC2 - FlowOut - PV
    "coolingframe_uc2_flowout_ll"                                                      NUMERIC(8,2),  -- 61-CoolingFrame - UC2 - FlowOut - LL
    "coolingframe_uc2_flowout_ul"                                                      NUMERIC(8,2),  -- 62-CoolingFrame - UC2 - FlowOut - UL
    "coolingframe_uc2_flowout_status"                                                      VARCHAR(20),  -- 63-CoolingFrame - UC2 - FlowOut - Status
    "coolingframe_lc1_tempin_pv"                                                      NUMERIC(8,2),  -- 64-CoolingFrame - LC1 - TempIn - PV
    "coolingframe_lc1_tempin_ll"                                                      NUMERIC(8,2),  -- 65-CoolingFrame - LC1 - TempIn - LL
    "coolingframe_lc1_tempin_ul"                                                      NUMERIC(8,2),  -- 66-CoolingFrame - LC1 - TempIn - UL
    "coolingframe_lc1_tempin_status"                                                      VARCHAR(20),  -- 67-CoolingFrame - LC1 - TempIn - Status
    "coolingframe_lc1_tempout_pv"                                                      NUMERIC(8,2),  -- 68-CoolingFrame - LC1 - TempOut - PV
    "coolingframe_lc1_tempout_ll"                                                      NUMERIC(8,2),  -- 69-CoolingFrame - LC1 - TempOut - LL
    "coolingframe_lc1_tempout_ul"                                                      NUMERIC(8,2),  -- 70-CoolingFrame - LC1 - TempOut - UL
    "coolingframe_lc1_tempout_status"                                                      VARCHAR(20),  -- 71-CoolingFrame - LC1 - TempOut - Status
    "coolingframe_lc1_flowout_pv"                                                      NUMERIC(8,2),  -- 72-CoolingFrame - LC1 - FlowOut - PV
    "coolingframe_lc1_flowout_ll"                                                      NUMERIC(8,2),  -- 73-CoolingFrame - LC1 - FlowOut - LL
    "coolingframe_lc1_flowout_ul"                                                      NUMERIC(8,2),  -- 74-CoolingFrame - LC1 - FlowOut - UL
    "coolingframe_lc1_flowout_status"                                                      VARCHAR(20),  -- 75-CoolingFrame - LC1 - FlowOut - Status
    "coolingframe_lc2_tempin_pv"                                                      NUMERIC(8,2),  -- 76-CoolingFrame - LC2 - TempIn - PV
    "coolingframe_lc2_tempin_ll"                                                      NUMERIC(8,2),  -- 77-CoolingFrame - LC2 - TempIn - LL
    "coolingframe_lc2_tempin_ul"                                                      NUMERIC(8,2),  -- 78-CoolingFrame - LC2 - TempIn - UL
    "coolingframe_lc2_tempin_status"                                                      VARCHAR(20),  -- 79-CoolingFrame - LC2 - TempIn - Status
    "coolingframe_lc2_tempout_pv"                                                      NUMERIC(8,2),  -- 80-CoolingFrame - LC2 - TempOut - PV
    "coolingframe_lc2_tempout_ll"                                                      NUMERIC(8,2),  -- 81-CoolingFrame - LC2 - TempOut - LL
    "coolingframe_lc2_tempout_ul"                                                      NUMERIC(8,2),  -- 82-CoolingFrame - LC2 - TempOut - UL
    "coolingframe_lc2_tempout_status"                                                      VARCHAR(20),  -- 83-CoolingFrame - LC2 - TempOut - Status
    "coolingframe_lc2_flowout_pv"                                                      NUMERIC(8,2),  -- 84-CoolingFrame - LC2 - FlowOut - PV
    "coolingframe_lc2_flowout_ll"                                                      NUMERIC(8,2),  -- 85-CoolingFrame - LC2 - FlowOut - LL
    "coolingframe_lc2_flowout_ul"                                                      NUMERIC(8,2),  -- 86-CoolingFrame - LC2 - FlowOut - UL
    "coolingframe_lc2_flowout_status"                                                      VARCHAR(20),  -- 87-CoolingFrame - LC2 - FlowOut - Status
    "soaktime_sp"                                                      NUMERIC(8,2),  -- 88-SoakTime - SP
    "soaktime_pv"                                                      NUMERIC(8,2),  -- 89-SoakTime - PV
    "soaktime_ll"                                                      NUMERIC(8,2),  -- 90-SoakTime - LL
    "soaktime_ul"                                                      NUMERIC(8,2),  -- 91-SoakTime - UL
    "soaktime_status"                                                      VARCHAR(20),  -- 92-Soaktime - Status
    "timeinair_mlf_tb_sp"                                                      NUMERIC(8,2),  -- 93-TimeinAir - MLF->TB, SP
    "timeinair_mlf_tb_pvt"                                                      NUMERIC(8,2),  -- 94-TimeinAir - MLF->TB, PVt
    "timeinair_mlf_tb_ll"                                                      NUMERIC(8,2),  -- 95-TimeinAir - MLF->TB, LL
    "timeinair_mlf_tb_ul"                                                      NUMERIC(8,2),  -- 96-TimeinAir - MLF->TB, UL
    "timeinair_mlf_tb_status"                                                      VARCHAR(20),  -- 97-TimeinAir - MLF->TB, Status
    "pyh_detailstatus"                                                      VARCHAR(20),  -- 0-PYH DetailStatus
    "pyh_target_c"                                                      SMALLINT,  -- 1-PYH Target °C
    "pyh_act_temp_c"                                                      NUMERIC(8,2),  -- 2-PYH  Act temp °C
    "pyh_lower_limit_c"                                                      SMALLINT,  -- 3-PYH Lower limit °C
    "pyh_stop_limit_c"                                                      SMALLINT,  -- 4-PYH Stop Limit °C
    "pyh_active"                                                      VARCHAR(20),  -- 5-PYH Active
    "ha_active"                                                      VARCHAR(20),  -- 6-HA Active
    "ha_status"                                                      VARCHAR(20),  -- 7-HA Status
    "ha_numberofdet"                                                      SMALLINT,  -- 8-HA NumberOfDet
    "ha_target_c"                                                      SMALLINT,  -- 9-HA Target, °C
    "ha_tempdet_1_c"                                                      NUMERIC(8,2),  -- 10-HA TempDet 1, °C
    "ha_tempdet_2_c"                                                      NUMERIC(8,2),  -- 11-HA TempDet 2, °C
    "ha_tempdet_3_c"                                                      NUMERIC(8,2),  -- 12-HA TempDet 3, °C
    "ha_tempdet_4_c"                                                      SMALLINT,  -- 13-HA TempDet 4, °C
    "ha_lower_limit_c"                                                      NUMERIC(8,2),  -- 14-HA Lower Limit, °C
    "ha_stop_limit_c"                                                      NUMERIC(8,2),  -- 15-HA Stop Limit, °C
    "pa_active"                                                      VARCHAR(20),  -- 16-PA Active
    "pa_status"                                                      VARCHAR(20),  -- 17-PA Status
    "pa_numberofdet"                                                      SMALLINT,  -- 18-PA NumberOfDet
    "pa_target"                                                      SMALLINT,  -- 19-PA Target, %
    "pa_posdet_1"                                                      NUMERIC(8,2),  -- 20-PA PosDet 1, %
    "pa_posdet_2"                                                      SMALLINT,  -- 21-PA PosDet 2, %
    "pa_posdet_3"                                                      SMALLINT,  -- 22-PA PosDet 3, %
    "pa_posdet_4"                                                      SMALLINT,  -- 23-PA PosDet 4, %
    "pa_stop_limit"                                                      SMALLINT,  -- 24-PA Stop Limit, %
    "tt_active"                                                      VARCHAR(20),  -- 25-TT Active
    "tt_det1_nr_of_aoi"                                                      SMALLINT,  -- 26-TT Det1 Nr of AOI
    "tt_det2_nr_of_aoi"                                                      SMALLINT,  -- 27-TT Det2 Nr of AOI
    "tt_det3_nr_of_aoi"                                                      SMALLINT,  -- 28-TT Det3 Nr of AOI
    "tt_det4_nr_of_aoi"                                                      SMALLINT,  -- 29-TT Det4 Nr of AOI
    "tt_det1_aoi1_mintemp"                                                      SMALLINT,  -- 30-TT Det1 AOI1 minTemp
    "tt_det1_aoi1_maxtemp"                                                      SMALLINT,  -- 31-TT Det1 AOI1 maxTemp
    "tt_det1_aoi2_mintemp"                                                      SMALLINT,  -- 32-TT Det1 AOI2 minTemp
    "tt_det1_aoi2_maxtemp"                                                      SMALLINT,  -- 33-TT Det1 AOI2 maxTemp
    "tt_det1_aoi3_mintemp"                                                      SMALLINT,  -- 34-TT Det1 AOI3 minTemp
    "tt_det1_aoi3_maxtemp"                                                      SMALLINT,  -- 35-TT Det1 AOI3 maxTemp
    "tt_det1_aoi4_mintemp"                                                      SMALLINT,  -- 36-TT Det1 AOI4 minTemp
    "tt_det1_aoi4_maxtemp"                                                      SMALLINT,  -- 37-TT Det1 AOI4 maxTemp
    "tt_det2_aoi1_mintemp"                                                      SMALLINT,  -- 38-TT Det2 AOI1 minTemp
    "tt_det2_aoi1_maxtemp"                                                      SMALLINT,  -- 39-TT Det2 AOI1 maxTemp
    "tt_det2_aoi2_mintemp"                                                      SMALLINT,  -- 40-TT Det2 AOI2 minTemp
    "tt_det2_aoi2_maxtemp"                                                      SMALLINT,  -- 41-TT Det2 AOI2 maxTemp
    "tt_det2_aoi3_mintemp"                                                      SMALLINT,  -- 42-TT Det2 AOI3 minTemp
    "tt_det2_aoi3_maxtemp"                                                      SMALLINT,  -- 43-TT Det2 AOI3 maxTemp
    "tt_det2_aoi4_mintemp"                                                      SMALLINT,  -- 44-TT Det2 AOI4 minTemp
    "tt_det2_aoi4_maxtemp"                                                      SMALLINT,  -- 45-TT Det2 AOI4 maxTemp
    "tt_det3_aoi1_mintemp"                                                      SMALLINT,  -- 46-TT Det3 AOI1 minTemp
    "tt_det3_aoi1_maxtemp"                                                      SMALLINT,  -- 47-TT Det3 AOI1 maxTemp
    "tt_det3_aoi2_mintemp"                                                      SMALLINT,  -- 48-TT Det3 AOI2 minTemp
    "tt_det3_aoi2_maxtemp"                                                      SMALLINT,  -- 49-TT Det3 AOI2 maxTemp
    "tt_det3_aoi3_mintemp"                                                      SMALLINT,  -- 50-TT Det3 AOI3 minTemp
    "tt_det3_aoi3_maxtemp"                                                      SMALLINT,  -- 51-TT Det3 AOI3 maxTemp
    "tt_det3_aoi4_mintemp"                                                      SMALLINT,  -- 52-TT Det3 AOI4 minTemp
    "tt_det3_aoi4_maxtemp"                                                      SMALLINT,  -- 53-TT Det3 AOI4 maxTemp
    "tt_det4_aoi1_mintemp"                                                      SMALLINT,  -- 54-TT Det4 AOI1 minTemp
    "tt_det4_aoi1_maxtemp"                                                      SMALLINT,  -- 55-TT Det4 AOI1 maxTemp
    "tt_det4_aoi2_mintemp"                                                      SMALLINT,  -- 56-TT Det4 AOI2 minTemp
    "tt_det4_aoi2_maxtemp"                                                      SMALLINT,  -- 57-TT Det4 AOI2 maxTemp
    "tt_det4_aoi3_mintemp"                                                      SMALLINT,  -- 58-TT Det4 AOI3 minTemp
    "tt_det4_aoi3_maxtemp"                                                      SMALLINT,  -- 59-TT Det4 AOI3 maxTemp
    "tt_det4_aoi4_mintemp"                                                      SMALLINT,  -- 60-TT Det4 AOI4 minTemp
    "tt_det4_aoi4_maxtemp"                                                      SMALLINT,  -- 61-TT Det4 AOI4 maxTemp
    "tt_det1_aoi1_ll"                                                      SMALLINT,  -- 62-TT Det1 AOI1 LL
    "tt_det1_aoi1_ul"                                                      SMALLINT,  -- 63-TT Det1 AOI1 UL
    "tt_det1_aoi2_ll"                                                      SMALLINT,  -- 64-TT Det1 AOI2 LL
    "tt_det1_aoi2_ul"                                                      SMALLINT,  -- 65-TT Det1 AOI2 UL
    "tt_det1_aoi3_ll"                                                      SMALLINT,  -- 66-TT Det1 AOI3 LL
    "tt_det1_aoi3_ul"                                                      SMALLINT,  -- 67-TT Det1 AOI3 UL
    "tt_det1_aoi4_ll"                                                      SMALLINT,  -- 68-TT Det1 AOI4 LL
    "tt_det1_aoi4_ul"                                                      SMALLINT,  -- 69-TT Det1 AOI4 UL
    "tt_det2_aoi1_ll"                                                      SMALLINT,  -- 70-TT Det2 AOI1 LL
    "tt_det2_aoi1_ul"                                                      SMALLINT,  -- 71-TT Det2 AOI1 UL
    "tt_det2_aoi2_ll"                                                      SMALLINT,  -- 72-TT Det2 AOI2 LL
    "tt_det2_aoi2_ul"                                                      SMALLINT,  -- 73-TT Det2 AOI2 UL
    "tt_det2_aoi3_ll"                                                      SMALLINT,  -- 74-TT Det2 AOI3 LL
    "tt_det2_aoi3_ul"                                                      SMALLINT,  -- 75-TT Det2 AOI3 UL
    "tt_det2_aoi4_ll"                                                      SMALLINT,  -- 76-TT Det2 AOI4 LL
    "tt_det2_aoi4_ul"                                                      SMALLINT,  -- 77-TT Det2 AOI4 UL
    "tt_det3_aoi1_ll"                                                      SMALLINT,  -- 78-TT Det3 AOI1 LL
    "tt_det3_aoi1_ul"                                                      SMALLINT,  -- 79-TT Det3 AOI1 UL
    "tt_det3_aoi2_ll"                                                      SMALLINT,  -- 80-TT Det3 AOI2 LL
    "tt_det3_aoi2_ul"                                                      SMALLINT,  -- 81-TT Det3 AOI2 UL
    "tt_det3_aoi3_ll"                                                      SMALLINT,  -- 82-TT Det3 AOI3 LL
    "tt_det3_aoi3_ul"                                                      SMALLINT,  -- 83-TT Det3 AOI3 UL
    "tt_det3_aoi4_ll"                                                      SMALLINT,  -- 84-TT Det3 AOI4 LL
    "tt_det3_aoi4_ul"                                                      SMALLINT,  -- 85-TT Det3 AOI4 UL
    "tt_det4_aoi1_ll"                                                      SMALLINT,  -- 86-TT Det4 AOI1 LL
    "tt_det4_aoi1_ul"                                                      SMALLINT,  -- 87-TT Det4 AOI1 UL
    "tt_det4_aoi2_ll"                                                      SMALLINT,  -- 88-TT Det4 AOI2 LL
    "tt_det4_aoi2_ul"                                                      SMALLINT,  -- 89-TT Det4 AOI2 UL
    "tt_det4_aoi3_ll"                                                      SMALLINT,  -- 90-TT Det4 AOI3 LL
    "tt_det4_aoi3_ul"                                                      SMALLINT,  -- 91-TT Det4 AOI3 UL
    "tt_det4_aoi4_ll"                                                      SMALLINT,  -- 92-TT Det4 AOI4 LL
    "tt_det4_aoi4_ul"                                                      SMALLINT,  -- 93-TT Det4 AOI4 UL
    "cam_trig_min"                                                      SMALLINT,  -- 94-Cam trig Min
    "cam_trig_sec"                                                      SMALLINT,  -- 95-Cam trig Sec
    "coolingtempupper_1_a10_32_sp"                                                      SMALLINT,  -- 0-CoolingTempUpper 1-A10.32, SP
    "coolingtempupper_1_a10_32_pv"                                                      SMALLINT,  -- 1-CoolingTempUpper 1-A10.32, PV
    "coolingtempupper_1_a10_32_ll"                                                      SMALLINT,  -- 2-CoolingTempUpper 1-A10.32, LL
    "coolingtempupper_1_a10_32_ul"                                                      SMALLINT,  -- 3-CoolingTempUpper 1-A10.32, UL
    "coolingtempupper_1_a10_34_sp"                                                      SMALLINT,  -- 4-CoolingTempUpper 1-A10.34, SP
    "coolingtempupper_1_a10_34_pv"                                                      SMALLINT,  -- 5-CoolingTempUpper 1-A10.34, PV
    "coolingtempupper_1_a10_34_ll"                                                      SMALLINT,  -- 6-CoolingTempUpper 1-A10.34, LL
    "coolingtempupper_1_a10_34_ul"                                                      SMALLINT,  -- 7-CoolingTempUpper 1-A10.34, UL
    "coolingtempupper_1_a10_42_sp"                                                      SMALLINT,  -- 8-CoolingTempUpper 1-A10.42, SP
    "coolingtempupper_1_a10_42_pv"                                                      SMALLINT,  -- 9-CoolingTempUpper 1-A10.42, PV
    "coolingtempupper_1_a10_42_ll"                                                      SMALLINT,  -- 10-CoolingTempUpper 1-A10.42, LL
    "coolingtempupper_1_a10_42_ul"                                                      SMALLINT,  -- 11-CoolingTempUpper 1-A10.42, UL
    "coolingtempupper_1_a10_44_sp"                                                      SMALLINT,  -- 12-CoolingTempUpper 1-A10.44, SP
    "coolingtempupper_1_a10_44_pv"                                                      SMALLINT,  -- 13-CoolingTempUpper 1-A10.44, PV
    "coolingtempupper_1_a10_44_ll"                                                      SMALLINT,  -- 14-CoolingTempUpper 1-A10.44, LL
    "coolingtempupper_1_a10_44_ul"                                                      SMALLINT,  -- 15-CoolingTempUpper 1-A10.44, UL
    "coolingflowupper_1_a10_32_sp"                                                      SMALLINT,  -- 16-CoolingFlowUpper 1-A10.32, SP
    "coolingflowupper_1_a10_32_pv"                                                      SMALLINT,  -- 17-CoolingFlowUpper 1-A10.32, PV
    "coolingflowupper_1_a10_32_ll"                                                      SMALLINT,  -- 18-CoolingFlowUpper 1-A10.32, LL
    "coolingflowupper_1_a10_32_ul"                                                      SMALLINT,  -- 19-CoolingFlowUpper 1-A10.32, UL
    "coolingflowupper_1_a10_34_sp"                                                      SMALLINT,  -- 20-CoolingFlowUpper 1-A10.34, SP
    "coolingflowupper_1_a10_34_pv"                                                      SMALLINT,  -- 21-CoolingFlowUpper 1-A10.34, PV
    "coolingflowupper_1_a10_34_ll"                                                      SMALLINT,  -- 22-CoolingFlowUpper 1-A10.34, LL
    "coolingflowupper_1_a10_34_ul"                                                      SMALLINT,  -- 23-CoolingFlowUpper 1-A10.34, UL
    "coolingflowupper_1_a10_42_sp"                                                      SMALLINT,  -- 24-CoolingFlowUpper 1-A10.42, SP
    "coolingflowupper_1_a10_42_pv"                                                      SMALLINT,  -- 25-CoolingFlowUpper 1-A10.42, PV
    "coolingflowupper_1_a10_42_ll"                                                      SMALLINT,  -- 26-CoolingFlowUpper 1-A10.42, LL
    "coolingflowupper_1_a10_42_ul"                                                      SMALLINT,  -- 27-CoolingFlowUpper 1-A10.42, UL
    "coolingflowupper_1_a10_44_sp"                                                      SMALLINT,  -- 28-CoolingFlowUpper 1-A10.44, SP
    "coolingflowupper_1_a10_44_pv"                                                      SMALLINT,  -- 29-CoolingFlowUpper 1-A10.44, PV
    "coolingflowupper_1_a10_44_ll"                                                      SMALLINT,  -- 30-CoolingFlowUpper 1-A10.44, LL
    "coolingflowupper_1_a10_44_ul"                                                      SMALLINT,  -- 31-CoolingFlowUpper 1-A10.44, UL
    "coolingtemplower_1_a10_12_sp"                                                      SMALLINT,  -- 32-CoolingTempLower 1-A10.12, SP
    "coolingtemplower_1_a10_12_pv"                                                      SMALLINT,  -- 33-CoolingTempLower 1-A10.12, PV
    "coolingtemplower_1_a10_12_ll"                                                      SMALLINT,  -- 34-CoolingTempLower 1-A10.12, LL
    "coolingtemplower_1_a10_12_ul"                                                      SMALLINT,  -- 35-CoolingTempLower 1-A10.12, UL
    "coolingtemplower_1_a10_14_sp"                                                      SMALLINT,  -- 36-CoolingTempLower 1-A10.14, SP
    "coolingtemplower_1_a10_14_pv"                                                      SMALLINT,  -- 37-CoolingTempLower 1-A10.14, PV
    "coolingtemplower_1_a10_14_ll"                                                      SMALLINT,  -- 38-CoolingTempLower 1-A10.14, LL
    "coolingtemplower_1_a10_14_ul"                                                      SMALLINT,  -- 39-CoolingTempLower 1-A10.14, UL
    "coolingtemplower_1_a10_22_sp"                                                      SMALLINT,  -- 40-CoolingTempLower 1-A10.22, SP
    "coolingtemplower_1_a10_22_pv"                                                      SMALLINT,  -- 41-CoolingTempLower 1-A10.22, PV
    "coolingtemplower_1_a10_22_ll"                                                      SMALLINT,  -- 42-CoolingTempLower 1-A10.22, LL
    "coolingtemplower_1_a10_22_ul"                                                      SMALLINT,  -- 43-CoolingTempLower 1-A10.22, UL
    "coolingtemplower_1_a10_24_sp"                                                      SMALLINT,  -- 44-CoolingTempLower 1-A10.24, SP
    "coolingtemplower_1_a10_24_pv"                                                      SMALLINT,  -- 45-CoolingTempLower 1-A10.24, PV
    "coolingtemplower_1_a10_24_ll"                                                      SMALLINT,  -- 46-CoolingTempLower 1-A10.24, LL
    "coolingtemplower_1_a10_24_ul"                                                      SMALLINT,  -- 47-CoolingTempLower 1-A10.24, UL
    "coolingflowlower_1_a10_12_sp"                                                      SMALLINT,  -- 48-CoolingFlowLower 1-A10.12, SP
    "coolingflowlower_1_a10_12_pv"                                                      SMALLINT,  -- 49-CoolingFlowLower 1-A10.12, PV
    "coolingflowlower_1_a10_12_ll"                                                      SMALLINT,  -- 50-CoolingFlowLower 1-A10.12, LL
    "coolingflowlower_1_a10_12_ul"                                                      SMALLINT,  -- 51-CoolingFlowLower 1-A10.12, UL
    "coolingflowlower_1_a10_14_sp"                                                      SMALLINT,  -- 52-CoolingFlowLower 1-A10.14, SP
    "coolingflowlower_1_a10_14_pv"                                                      SMALLINT,  -- 53-CoolingFlowLower 1-A10.14, PV
    "coolingflowlower_1_a10_14_ll"                                                      SMALLINT,  -- 54-CoolingFlowLower 1-A10.14, LL
    "coolingflowlower_1_a10_14_ul"                                                      SMALLINT,  -- 55-CoolingFlowLower 1-A10.14, UL
    "coolingflowlower_1_a10_22_sp"                                                      SMALLINT,  -- 56-CoolingFlowLower 1-A10.22, SP
    "coolingflowlower_1_a10_22_pv"                                                      SMALLINT,  -- 57-CoolingFlowLower 1-A10.22, PV
    "coolingflowlower_1_a10_22_ll"                                                      SMALLINT,  -- 58-CoolingFlowLower 1-A10.22, LL
    "coolingflowlower_1_a10_22_ul"                                                      SMALLINT,  -- 59-CoolingFlowLower 1-A10.22, UL
    "coolingflowlower_1_a10_24_sp"                                                      SMALLINT,  -- 60-CoolingFlowLower 1-A10.24, SP
    "coolingflowlower_1_a10_24_pv"                                                      SMALLINT,  -- 61-CoolingFlowLower 1-A10.24, PV
    "coolingflowlower_1_a10_24_ll"                                                      SMALLINT,  -- 62-CoolingFlowLower 1-A10.24, LL
    "coolingflowlower_1_a10_24_ul"                                                      SMALLINT,  -- 63-CoolingFlowLower 1-A10.24, UL
    "coolingpressureupper_1_a10_33_sp"                                                      SMALLINT,  -- 64-CoolingPressureUpper 1-A10.33, SP
    "coolingpressureupper_1_a10_33_pv"                                                      SMALLINT,  -- 65-CoolingPressureUpper 1-A10.33, PV
    "coolingpressureupper_1_a10_33_ll"                                                      NUMERIC(8,2),  -- 66-CoolingPressureUpper 1-A10.33, LL
    "coolingpressureupper_1_a10_33_ul"                                                      SMALLINT,  -- 67-CoolingPressureUpper 1-A10.33, UL
    "coolingpressureupper_1_a10_35_sp"                                                      SMALLINT,  -- 68-CoolingPressureUpper 1-A10.35, SP
    "coolingpressureupper_1_a10_35_pv"                                                      SMALLINT,  -- 69-CoolingPressureUpper 1-A10.35, PV
    "coolingpressureupper_1_a10_35_ll"                                                      NUMERIC(8,2),  -- 70-CoolingPressureUpper 1-A10.35, LL
    "coolingpressureupper_1_a10_35_ul"                                                      SMALLINT,  -- 71-CoolingPressureUpper 1-A10.35, UL
    "coolingpressureupper_1_a10_43_sp"                                                      SMALLINT,  -- 72-CoolingPressureUpper 1-A10.43, SP
    "coolingpressureupper_1_a10_43_pv"                                                      SMALLINT,  -- 73-CoolingPressureUpper 1-A10.43, PV
    "coolingpressureupper_1_a10_43_ll"                                                      NUMERIC(8,2),  -- 74-CoolingPressureUpper 1-A10.43, LL
    "coolingpressureupper_1_a10_43_ul"                                                      SMALLINT,  -- 75-CoolingPressureUpper 1-A10.43, UL
    "coolingpressureupper_1_a10_45_sp"                                                      SMALLINT,  -- 76-CoolingPressureUpper 1-A10.45, SP
    "coolingpressureupper_1_a10_45_pv"                                                      SMALLINT,  -- 77-CoolingPressureUpper 1-A10.45, PV
    "coolingpressureupper_1_a10_45_ll"                                                      NUMERIC(8,2),  -- 78-CoolingPressureUpper 1-A10.45, LL
    "coolingpressureupper_1_a10_45_ul"                                                      SMALLINT,  -- 79-CoolingPressureUpper 1-A10.45, UL
    "coolingpressurelower_1_a10_13_sp"                                                      SMALLINT,  -- 80-CoolingPressureLower 1-A10.13, SP
    "coolingpressurelower_1_a10_13_pv"                                                      SMALLINT,  -- 81-CoolingPressureLower 1-A10.13, PV
    "coolingpressurelower_1_a10_13_ll"                                                      NUMERIC(8,2),  -- 82-CoolingPressureLower 1-A10.13, LL
    "coolingpressurelower_1_a10_13_ul"                                                      SMALLINT,  -- 83-CoolingPressureLower 1-A10.13, UL
    "coolingpressurelower_1_a10_15_sp"                                                      SMALLINT,  -- 84-CoolingPressureLower 1-A10.15, SP
    "coolingpressurelower_1_a10_15_pv"                                                      SMALLINT,  -- 85-CoolingPressureLower 1-A10.15, PV
    "coolingpressurelower_1_a10_15_ll"                                                      NUMERIC(8,2),  -- 86-CoolingPressureLower 1-A10.15, LL
    "coolingpressurelower_1_a10_15_ul"                                                      SMALLINT,  -- 87-CoolingPressureLower 1-A10.15, UL
    "coolingpressurelower_1_a10_23_sp"                                                      SMALLINT,  -- 88-CoolingPressureLower 1-A10.23, SP
    "coolingpressurelower_1_a10_23_pv"                                                      SMALLINT,  -- 89-CoolingPressureLower 1-A10.23, PV
    "coolingpressurelower_1_a10_23_ll"                                                      NUMERIC(8,2),  -- 90-CoolingPressureLower 1-A10.23, LL
    "coolingpressurelower_1_a10_23_ul"                                                      SMALLINT,  -- 91-CoolingPressureLower 1-A10.23, UL
    "coolingpressurelower_1_a10_25_sp"                                                      SMALLINT,  -- 92-CoolingPressureLower 1-A10.25, SP
    "coolingpressurelower_1_a10_25_pv"                                                      SMALLINT,  -- 93-CoolingPressureLower 1-A10.25, PV
    "coolingpressurelower_1_a10_25_ll"                                                      NUMERIC(8,2),  -- 94-CoolingPressureLower 1-A10.25, LL
    "coolingpressurelower_1_a10_25_ul"                                                      SMALLINT,  -- 95-CoolingPressureLower 1-A10.25, UL
    "coolingtemp_status"                                                      VARCHAR(20),  -- 96-CoolingTemp Status
    "coolingflowstatus"                                                      VARCHAR(20),  -- 97-CoolingFlowStatus
    "coolingpressurestatus"                                                      VARCHAR(20),  -- 98-CoolingPressureStatus
    "press_force_sp"                                                      SMALLINT,  -- 99-Press force, SP
    "press_force_pv"                                                      SMALLINT,  -- 100-Press force, PV
    "press_force_ll"                                                      SMALLINT,  -- 101-Press force, LL
    "press_force_ul"                                                      SMALLINT,  -- 102-Press force, UL
    "press_force_status"                                                      VARCHAR(20),  -- 103-Press force, Status
    "dwell_time_sp"                                                      NUMERIC(8,2),  -- 104-Dwell time, SP
    "dwell_time_pv"                                                      SMALLINT,  -- 105-Dwell time, PV
    "dwell_time_ll"                                                      SMALLINT,  -- 106-Dwell time, LL
    "dwell_time_ul"                                                      SMALLINT,  -- 107-Dwell time, UL
    "dwell_time_status"                                                      VARCHAR(20),  -- 108-Dwell time, Status
    "closing_time_sp"                                                      NUMERIC(8,2),  -- 109-Closing time, SP
    "closing_time_pv"                                                      NUMERIC(8,2),  -- 110-Closing time, PV
    "closing_time_ll"                                                      NUMERIC(8,2),  -- 111-Closing time, LL
    "closing_time_ul"                                                      NUMERIC(8,2),  -- 112-Closing time, UL
    "closing_time_status"                                                      VARCHAR(20),  -- 113-Closing time, Status
    "timeinair_mlf_tb_press_sp"                                                      SMALLINT,  -- 114-TimeinAir MLF/TB -> Press, SP
    "timeinair_mlf_tb_press_pvt"                                                      NUMERIC(8,2),  -- 115-TimeinAir MLF/TB -> Press, PVt
    "timeinair_mlf_tb_press_ll"                                                      SMALLINT,  -- 116-TimeinAir MLF/TB -> Press, LL
    "timeinair_mlf_tb_press_ul"                                                      SMALLINT,  -- 117-TimeinAir MLF/TB -> Press, UL
    "timeinair_mlf_tb_press_status"                                                      VARCHAR(20),  -- 118-TimeinAir MLF/TB -> Press, Status
    "pyc_status"                                                      VARCHAR(20),  -- 0-PYC Status
    "pyc_target_c"                                                      SMALLINT,  -- 1-PYC Target, °C
    "pyc_act_temp_c"                                                      SMALLINT,  -- 2-PYC Act temp °C
    "pyc_upper_limit_c"                                                      SMALLINT,  -- 3-PYC Upper Limit, °C
    "pyc_active"                                                      VARCHAR(20),  -- 4-PYC  Active
    "ca_active"                                                      VARCHAR(20),  -- 5-CA Active
    "ca_cold_status"                                                      VARCHAR(20),  -- 6-CA Cold Status
    "ca_numberofdet"                                                      SMALLINT,  -- 7-CA NumberOfDet
    "ca_target_c"                                                      SMALLINT,  -- 8-CA Target, °C
    "ca_tempdet_1_c"                                                      NUMERIC(8,2),  -- 9-CA TempDet 1, °C
    "ca_tempdet_2_c"                                                      NUMERIC(8,2),  -- 10-CA TempDet 2, °C
    "ca_tempdet_3_c"                                                      NUMERIC(8,2),  -- 11-CA TempDet 3, °C
    "ca_tempdet_4_c"                                                      SMALLINT,  -- 12-CA TempDet 4, °C
    "ca_limitscrap_c"                                                      NUMERIC(8,2),  -- 13-CA LimitScrap °C
    "recipe_mlf"                                                      VARCHAR(60),  -- Recipe MLF
    "recipe_ipm"                                                      VARCHAR(60),  -- Recipe IPM
    "recipe_pr1"                                                      VARCHAR(60),  -- Recipe Pr1

);

-- ============================================================
-- Indeksy
-- ============================================================

-- Klucz biznesowy: jeden cykl = jeden timestamp + receptura
CREATE UNIQUE INDEX IF NOT EXISTS "uix_daimler_process_log_dt_recipe"
    ON "production"."daimler_process_log" ("date_time", "recipe_mlf");

-- Podstawowy filtr czasowy dla zapytań analitycznych
CREATE INDEX IF NOT EXISTS "ix_daimler_process_log_date_time"
    ON "production"."daimler_process_log" ("date_time" DESC);

-- Filtr po pliku źródłowym (ułatwia debugowanie i re-load)
CREATE INDEX IF NOT EXISTS "ix_daimler_process_log_source_file"
    ON "production"."daimler_process_log" ("source_file");

-- ============================================================
-- Tabela kontrolna ładowania przyrostowego
-- ============================================================

CREATE TABLE IF NOT EXISTS "production"."csv_load_state" (
    "file_path"        VARCHAR(500) PRIMARY KEY,
    "last_loaded_dt"   TIMESTAMP,          -- ostatni Date-Time wczytany z pliku
    "rows_total"       INTEGER,             -- ile wierszy było w pliku przy ostatnim imporcie
    "last_run_at"      TIMESTAMPTZ NOT NULL DEFAULT now(),
    "last_run_status"  VARCHAR(20)  NOT NULL DEFAULT 'ok',
    "error_msg"        TEXT
);
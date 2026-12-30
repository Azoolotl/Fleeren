package com.azoolotl.fleeren;

import net.fabricmc.api.ModInitializer;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Main entry point for the Fleeren Fabric mod.
 */
public final class Fleeren implements ModInitializer {
    public static final String MOD_ID = "fleeren";
    public static final Logger LOGGER = LoggerFactory.getLogger(MOD_ID);

    @Override
    public void onInitialize() {
        LOGGER.info("Fleeren initialized.");
    }
}

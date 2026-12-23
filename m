From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rasterio: 0.23.0 -> 0.25.2
Date: Wed, 23 Dec 2026 15:27:47 +0000
Message-ID: <606217.c7998252144@nixpkgs.nixlore.dev>
In-Reply-To: <606217@nixpkgs.nixlore.dev>
References: <606217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606217#issuecomment-7998252144
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223152747.PKXOdIgJJPeBQbFb9Dth6Bnz5T1rjlyOw3_BwClVflM@z>

@sikmir do you have some logs about these failures?

That's gdal fail:
```sh
gdal> FAILED utilities/test_gdalalg_raster_reproject.py::test_gdalalg_raster_reproject_complete_output_crs - AssertionError: assert '4326\\ --' in '\nERROR ret code = -5'
gdal> = 1 failed, 20671 passed, 2047 skipped, 45 deselected, 5 xfailed, 4 warnings in 592.38s (0:09:52) =
```

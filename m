From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No support for canon lasor printer. (CAPT Printer Driver for Linux)
Date: Mon, 17 Jul 2017 15:13:42 +0000
Message-ID: <27323.c315785127@nixpkgs.nixlore.dev>
In-Reply-To: <27323@nixpkgs.nixlore.dev>
References: <27323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27323#issuecomment-315785127
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, you can do it without installing CAPT driver.
1. Download and extract driver
2. `cd ./Src`
3. `tar -xf cndrvcups-capt-2.71-1.tar.gz`
4. `./cndrvcups-capt-2.71/ppd/` will contain bunch of .ppd files.
5. Install printer via CUPS using file `CNCUPSLBP3050CAPTK.ppd`

As for download link, you can get link of downloaded file from browser. For me it is http://gdlp01.c-wss.com/gds/6/0100004596/05/linux-capt-drv-v271-uken.tar.gz and it works from several locations.
Fetching does not seem to be restricted by license, and wget works fine.

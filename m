From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpsbabel: fix darwin build
Date: Tue, 07 Mar 2017 00:33:31 +0000
Message-ID: <23572.c284581627@nixpkgs.nixlore.dev>
In-Reply-To: <23572@nixpkgs.nixlore.dev>
References: <23572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23572#issuecomment-284581627
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the tests failed

```
Running ./testo.d/tomtom_asc.test
--- ./reference/tomtom_poi.asc	2016-11-27 14:05:58.000000000 +0000
+++ /tmp/gpsbabel.29744/tomtom_poi.asc	2017-03-07 00:24:01.000000000 +0000
@@ -1,7 +1,7 @@
  TomTom Navigator Places of Interest
  GPSBabel- ASCII Export
   Points
- Created at: Thu Jan 01 00:00:00 1970
+ Created at: Thu M01 01 00:00:00 1970
 -71.119277,42.438878,"5066"
 -71.119689,42.439227,"5067"
 -71.116146,42.438917,"5096"
ERROR comparing ./reference/tomtom_poi.asc /tmp/gpsbabel.29744/tomtom_poi.asc
Running ./testo.d/tomtom_itn.test
```

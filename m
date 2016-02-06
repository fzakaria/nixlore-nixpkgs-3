From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curl sources cannot be downloaded
Date: Sat, 06 Feb 2016 19:50:17 +0000
Message-ID: <12816.c180846060@nixpkgs.nixlore.dev>
In-Reply-To: <12816@nixpkgs.nixlore.dev>
References: <12816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12816#issuecomment-180846060
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  name = "curl-7.45.0";

  src = fetchurl {
    url = "http://ngcobalt13.uxnr.de/mirror/curl/${name}.tar.bz2";
    sha256 = "1slq5c0v9wa8hajgimhkxhvsrd07jmih8sa3gjsl597qp5k4w5b5";
  };
```

From : https://curl.haxx.se/latest.cgi?curl=tar.bz2
They have github too and they are tagging releases if that helps at all https://github.com/curl/curl/releases

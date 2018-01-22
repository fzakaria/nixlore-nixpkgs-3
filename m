From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subsurface: 4.7.2 -> 4.7.5
Date: Mon, 22 Jan 2018 15:59:00 +0000
Message-ID: <33251.c359469357@nixpkgs.nixlore.dev>
In-Reply-To: <33251@nixpkgs.nixlore.dev>
References: <33251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33251#issuecomment-359469357
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bkchr I'm on NixOS, not MacOS.
```
MapWidget.qml: cannot find a plugin named: googlemaps
```

is also shown in the stdout - sorry, missed this one.

So it looks pretty much the same as the linked issue.

[Build logs](https://nix-cache.s3.amazonaws.com/log/iqc3p8cw352w2lfgwgz0gf403zr76ygp-subsurface-4.7.5.drv) show:
```
-- Cannot find libqtgeoservices_googlemaps.so
```

So yes, this might need patching from our side.

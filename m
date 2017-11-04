From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tortoisehg: 4.1.1 -> 4.3.1
Date: Sat, 04 Nov 2017 12:28:03 +0000
Message-ID: <31240.c341893099@nixpkgs.nixlore.dev>
In-Reply-To: <31240@nixpkgs.nixlore.dev>
References: <31240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31240#issuecomment-341893099
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just checked that license dialog doesn't show license. You may add
```
      mkdir -p $out/share/doc/tortoisehg
      cp COPYING.txt $out/share/doc/tortoisehg/Copying.txt.gz
```
to `installPhase` if you wish to fix it. Probably should report to upstream, because this fix looks very ad-hoc

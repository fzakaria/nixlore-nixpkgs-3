From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi-ffmpeg-codecs build fails
Date: Fri, 27 Apr 2018 12:43:02 +0000
Message-ID: <39590.c384958913@nixpkgs.nixlore.dev>
In-Reply-To: <39590@nixpkgs.nixlore.dev>
References: <39590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39590#issuecomment-384958913
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried bluntly update the chromium source where codecs stored. But it failed:
```
source root is chromium-65.0.3325.18
setting SOURCE_DATE_EPOCH to timestamp 1516911185 of file chromium-65.0.3325.18/skia/ext/skia_commit_hash.h
patching sources
applying patch /nix/store/wkc502916v4spj8rlsfmfyi507wci0mw-chromium-gn-bootstrap-r14.patch
patching file tools/gn/bootstrap/bootstrap.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
patch unexpectedly ends in middle of line
2 out of 2 hunks ignored -- saving rejects to file tools/gn/bootstrap/bootstrap.py.rej
builder for '/nix/store/kpf5424vly9yxhfkqibkjikg3isz64z2-vivaldi-ffmpeg-codecs-65.0.3325.18.drv' failed with exit code 1
```

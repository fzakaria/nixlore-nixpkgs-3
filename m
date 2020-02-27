From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edid-generator: init at unstable-2018-03-15
Date: Thu, 27 Feb 2020 19:21:53 +0000
Message-ID: <81200.c592132622@nixpkgs.nixlore.dev>
In-Reply-To: <81200@nixpkgs.nixlore.dev>
References: <81200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81200#issuecomment-592132622
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something still seems to be wrong with these edid files:

```
[    4.978469] [drm:edid_load [drm]] *ERROR* Size of EDID firmware "edid/1280x800_60.00.bin" is invalid (expected 6272, got 130
```

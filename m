From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11.settings.libXNVCtrl: set OUTPUTDIR for build
Date: Tue, 02 Jul 2019 21:19:46 +0000
Message-ID: <64165.r257155813@nixpkgs.nixlore.dev>
In-Reply-To: <64165@nixpkgs.nixlore.dev>
References: <64165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64165#pullrequestreview-257155813
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with
```
nixos-rebuild boot -I nixpkgs=/alt/nixpkgs-channels
```
after applying the patch to a clone of `nixpkgs-channels`

Reviewed-by: romildo <romildo@users.noreply.github.com>

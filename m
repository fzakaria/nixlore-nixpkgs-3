From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg-3.4: apply fix CVE CVE-2017-16840
Date: Tue, 28 Nov 2017 17:22:56 +0000
Message-ID: <32126.c347597789@nixpkgs.nixlore.dev>
In-Reply-To: <32126@nixpkgs.nixlore.dev>
References: <32126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32126#issuecomment-347597789
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I think we would better convert such usages of `patchPhase` to `prePatch` or `postPatch`, so that the usual `patches` attribute works as well.

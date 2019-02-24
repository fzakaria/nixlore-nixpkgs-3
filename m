From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix darwin bootstrapping
Date: Sun, 24 Feb 2019 15:41:45 +0000
Message-ID: <56291.c466787816@nixpkgs.nixlore.dev>
In-Reply-To: <56291@nixpkgs.nixlore.dev>
References: <56291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56291#issuecomment-466787816
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's perhaps no big deal, as it's darwin that's the significant bottleneck on our Hydra.  If we had linux-specific patches that occasionally change and cause mass darwin rebuilds, that would be different.

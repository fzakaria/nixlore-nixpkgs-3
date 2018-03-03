From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkd: also load builtin modules
Date: Sat, 03 Mar 2018 19:22:05 +0000
Message-ID: <29768.c370172863@nixpkgs.nixlore.dev>
In-Reply-To: <29768@nixpkgs.nixlore.dev>
References: <29768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29768#issuecomment-370172863
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92: stable network interfaces got broken by this commit (or the test): https://hydra.nixos.org/build/70356440  I haven't yet looked into the real reasons.

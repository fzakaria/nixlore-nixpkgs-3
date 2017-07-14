From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/trunk-combined fails to evaluate
Date: Fri, 14 Jul 2017 12:27:05 +0000
Message-ID: <27381.c315347305@nixpkgs.nixlore.dev>
In-Reply-To: <27381@nixpkgs.nixlore.dev>
References: <27381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27381#issuecomment-315347305
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have occasionally seen this error earlier as well.  I'm not sure why it's non-deterministic, but perhaps we should increase this limit at least on Hydra...

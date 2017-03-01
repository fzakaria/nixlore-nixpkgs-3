From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 17.03
Date: Wed, 01 Mar 2017 09:33:41 +0000
Message-ID: <23253.c283290426@nixpkgs.nixlore.dev>
In-Reply-To: <23253@nixpkgs.nixlore.dev>
References: <23253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23253#issuecomment-283290426
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I picked some stuff from staging that I trust.  I know little about the python stuff in there, so I omitted those changes (/cc @FRidh) which made this a relatively large rebuild when compared to staging.

I created `staging-17.03` branch and [corresponding jobset](http://hydra.nixos.org/jobset/nixos/staging-17.03) so that we're not slowed down when fixing stuff directly on 17.03.

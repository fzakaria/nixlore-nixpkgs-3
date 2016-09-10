From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix.optimise service
Date: Sat, 10 Sep 2016 16:11:32 +0000
Message-ID: <18378.c246120246@nixpkgs.nixlore.dev>
In-Reply-To: <18378@nixpkgs.nixlore.dev>
References: <18378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18378#issuecomment-246120246
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 auto-optimisation is handled internally by libstore, when the option is enabled it'll run optimisation after certain operations. I guess this comes down to whether your proposed service is an adequate replacement for people who can't use auto-optimisation.

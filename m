From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "audit: 2.4.4 -> 2.6.6"
Date: Sat, 27 Aug 2016 11:40:46 +0000
Message-ID: <18027.c242912384@nixpkgs.nixlore.dev>
In-Reply-To: <18027@nixpkgs.nixlore.dev>
References: <18027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18027#issuecomment-242912384
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RamKromberg try `boot.kernelParams = [ "audit=0" ]`.

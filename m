From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardeningEnable and hardeningDisable not documented
Date: Sat, 24 Sep 2016 01:07:51 +0000
Message-ID: <18887.c249335424@nixpkgs.nixlore.dev>
In-Reply-To: <18887@nixpkgs.nixlore.dev>
References: <18887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18887#issuecomment-249335424
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hardeningEnable` just enables optional hardening flags. To disable all hardening, there's a special `"all"` flag. That's indeed undocumented and should be fixed.

This would disable all hardening: `hardeningDisable = [ "all" ]`.

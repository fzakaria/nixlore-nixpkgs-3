From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox fails to build on release-17.09
Date: Thu, 16 Nov 2017 18:33:09 +0000
Message-ID: <31706.c345015667@nixpkgs.nixlore.dev>
In-Reply-To: <31706@nixpkgs.nixlore.dev>
References: <31706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31706#issuecomment-345015667
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I've reverted your firefox bump in 5e3cfdeb6228ae03e30bd331cd6b676cb7018536 on 17.09 for now because it blocks channel releases. The ACME fix from #31745 has to be shipped asap.

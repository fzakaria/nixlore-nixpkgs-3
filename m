From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OracleJDK: use fetchurl instead of requireFile
Date: Wed, 25 Feb 2015 09:45:29 +0000
Message-ID: <6557.c75932235@nixpkgs.nixlore.dev>
In-Reply-To: <6557@nixpkgs.nixlore.dev>
References: <6557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6557#issuecomment-75932235
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm no lawyer, but I think that bypassing the license agreement might not be a legally clean way (it might also depend on jurisdiction, I guess). Maybe with something like the ML-suggested `allowLicenses = [ pkgs.licenses.oracle-jdk-EULA ];`... but I can't really say either way.

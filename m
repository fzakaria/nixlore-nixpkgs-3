From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] unzip: CVE-2019-13232 (release-19.03)
Date: Sat, 20 Jul 2019 11:01:52 +0000
Message-ID: <64910.c513458075@nixpkgs.nixlore.dev>
In-Reply-To: <64910@nixpkgs.nixlore.dev>
References: <64910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64910#issuecomment-513458075
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @vcunat the ``docbook5`` regression has been fixed by upgrading the package from 5.0 to 5.0.1.

The question is, how we want to approach this in release-19.03 and if this CVE severity outweighs updating ``docbook5`` and ``haskellPackages.zip-archive`` (regressions found so far) in the stable release branch? My option would be probably not, but it's up to the security team to make this call I think.

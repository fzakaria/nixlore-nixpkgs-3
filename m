From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Clean up / normalize java references and make icedtea the default jre / jdk
Date: Tue, 06 Jan 2015 21:42:08 +0000
Message-ID: <5526.c68939045@nixpkgs.nixlore.dev>
In-Reply-To: <5526@nixpkgs.nixlore.dev>
References: <5526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5526#issuecomment-68939045
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also use IcedTea as my default JDK /JRE. My motivation was due to security concerns, because at the time I created the IcedTea derivations it seemed that IcedTea was putting out releases with security fixes far more frequently than OpenJDK.

Although, now that I look into it again, it could simply have been that I've always been really confused about the OpenJDK release process, since I can't seem to figure out where to look for OpenJDK releases, release notes, or which version I should be using...

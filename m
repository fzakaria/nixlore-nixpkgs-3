From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Intel Parallel Studio stdenv
Date: Mon, 15 Jan 2018 21:54:35 +0000
Message-ID: <32434.c357797659@nixpkgs.nixlore.dev>
In-Reply-To: <32434@nixpkgs.nixlore.dev>
References: <32434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32434#issuecomment-357797659
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One specific question: why does buildFHSUserEnv's targetPkgs and multiPkgs attributes need to be functions taking pkgs as an argument? Is there something wrong with just importing the the things you need yourself?

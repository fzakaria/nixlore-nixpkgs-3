From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cntk: mark as broken with python 3.7
Date: Tue, 09 Apr 2019 20:06:53 +0000
Message-ID: <59178.c481414716@nixpkgs.nixlore.dev>
In-Reply-To: <59178@nixpkgs.nixlore.dev>
References: <59178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59178#issuecomment-481414716
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I restricted the broken attribute to python 3.7

@GrahamcOfBorg build python27Packages.cntk
@GrahamcOfBorg build python36Packages.cntk

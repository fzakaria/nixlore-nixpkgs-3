From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: build only with go 1.6
Date: Fri, 15 Apr 2016 00:59:27 +0000
Message-ID: <14709.c210229425@nixpkgs.nixlore.dev>
In-Reply-To: <14709@nixpkgs.nixlore.dev>
References: <14709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14709#issuecomment-210229425
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angus-g net_go14 does it this way. maybe we don't need that line at all because the version is set by `go16Packages`, but it's more safe that it newer get's build with an incompatible version. your suggested way would support go1.7 and up, so i changed it. thanks!

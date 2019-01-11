From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: 7-2018-q2-update -> 8-2018-q4-major
Date: Fri, 11 Jan 2019 01:03:19 +0000
Message-ID: <53744.c453326701@nixpkgs.nixlore.dev>
In-Reply-To: <53744@nixpkgs.nixlore.dev>
References: <53744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53744#issuecomment-453326701
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak I am against this as gcc-arm-embedded versions are not really backward compatible and that manifests in much more ways in embedded projects. (i.e., many embedded projects do not compile or even crash with newer versions of gcc)

FWIW, that was previously discussed at https://github.com/NixOS/nixpkgs/pull/52146

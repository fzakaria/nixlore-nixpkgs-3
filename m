From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.12.6 -> 2.13.1
Date: Fri, 11 Jan 2019 00:31:14 +0000
Message-ID: <53759.c453318106@nixpkgs.nixlore.dev>
In-Reply-To: <53759@nixpkgs.nixlore.dev>
References: <53759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53759#issuecomment-453318106
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Be careful updating fontconfig, has impact on font caches and the configurations generated, esp re:backwards compatibility.

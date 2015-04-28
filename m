From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] I2p: fix service
Date: Tue, 28 Apr 2015 13:07:45 +0000
Message-ID: <7613.c97054474@nixpkgs.nixlore.dev>
In-Reply-To: <7613@nixpkgs.nixlore.dev>
References: <7613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7613#issuecomment-97054474
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jdk and jre refer to icedtea, openjdk or oraclejdk in order of availability. They are also the canonical point for packageOverrides, thus packages should respect them, except if they depend hard on a specific vm.

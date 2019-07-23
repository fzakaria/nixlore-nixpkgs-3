From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.moto's dependencies collide with each other
Date: Tue, 23 Jul 2019 19:59:02 +0000
Message-ID: <65287.c514360914@nixpkgs.nixlore.dev>
In-Reply-To: <65287@nixpkgs.nixlore.dev>
References: <65287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65287#issuecomment-514360914
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another solution is to increase (or was it decrease?) the priority of the `jsonpatch` package so it takes precedence. Though I am not sure whether this solution works.

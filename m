From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jo: 1.1 -> 1.2
Date: Tue, 07 May 2019 09:25:48 +0000
Message-ID: <61040.c490005426@nixpkgs.nixlore.dev>
In-Reply-To: <61040@nixpkgs.nixlore.dev>
References: <61040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61040#issuecomment-490005426
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has a small test suite that can be enabled by adding `doCheck = true;`

Also `jo -v` still reports being v1.1 but it's only because upstream tagged as "1.2" the commit just before bumping the version number in configure.ac

From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Qt with accessibility support
Date: Sun, 13 Dec 2020 15:03:15 +0000
Message-ID: <39499.c744020216@nixpkgs.nixlore.dev>
In-Reply-To: <39499@nixpkgs.nixlore.dev>
References: <39499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39499#issuecomment-744020216
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to find out if Qt needs `at-spi2-atk` or `at-spi2-core`, but it should be enough just to add the necessary package(s) to `buildInputs`. It will have to go into `staging` branch, of course.

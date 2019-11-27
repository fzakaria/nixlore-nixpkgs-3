From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: init at 2019-11-14
Date: Wed, 27 Nov 2019 07:04:20 +0000
Message-ID: <73097.c558959135@nixpkgs.nixlore.dev>
In-Reply-To: <73097@nixpkgs.nixlore.dev>
References: <73097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73097#issuecomment-558959135
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli - Okay, added a test that exercises both the `gvisor do` subcommand and gvisor when it's being used as a Docker runtime. I hadn't previously tested the `gvisor do` subcommand, so I also added a patch to ensure that the path to `ip`/`ipconfig`/`sysctl` is absolute.

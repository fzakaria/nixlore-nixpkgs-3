From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmtrash: init at 1.13
Date: Sun, 22 Mar 2020 11:44:53 +0000
Message-ID: <83061.c602186605@nixpkgs.nixlore.dev>
In-Reply-To: <83061@nixpkgs.nixlore.dev>
References: <83061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83061#issuecomment-602186605
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- repo name was changed to `pname` as @msteen suggested.
- I combined `postFixup` script into `installPhase`
- I added a couple missing dependencies: coreutils, which, getopt

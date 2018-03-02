From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Switch to Nix 2.0
Date: Fri, 02 Mar 2018 18:11:00 +0000
Message-ID: <34636.c370003919@nixpkgs.nixlore.dev>
In-Reply-To: <34636@nixpkgs.nixlore.dev>
References: <34636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34636#issuecomment-370003919
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the builds are performed in the target store, should it be documented that to have `/tmp` for the build also in the target filesystem, the user should set `TMPDIR`? (Or do I misunderstand the situation?)

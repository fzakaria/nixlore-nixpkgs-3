From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crystal nix derivation broken?
Date: Wed, 03 Jan 2018 10:53:57 +0000
Message-ID: <31622.c354984630@nixpkgs.nixlore.dev>
In-Reply-To: <31622@nixpkgs.nixlore.dev>
References: <31622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31622#issuecomment-354984630
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a problem. It's `/tmp` with `noexec`.
Removing `noexec` solved this problem.

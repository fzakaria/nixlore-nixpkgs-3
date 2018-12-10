From: "nlvw" <nlvw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Bitwarden Client (GUI & CLI) & Server
Date: Mon, 10 Dec 2018 19:35:49 +0000
Message-ID: <51212.c445943842@nixpkgs.nixlore.dev>
In-Reply-To: <51212@nixpkgs.nixlore.dev>
References: <51212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51212#issuecomment-445943842
X-GitHub-Login: nlvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've closed my pull request for the bitwarden-cli due to the restrictions of the required sandbox mode. This is due to Node not being allowed to manage its own native dependencies.  Node2Nix looks to be overly complex and I cannot see the reason to not let advanced programming languages like node, rust, and python manage their own native dependencies.

Best of luck, and my thanks, for anyone who decides to package these applications.

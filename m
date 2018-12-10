From: "nlvw" <nlvw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: init at 1.6.0
Date: Mon, 10 Dec 2018 19:33:48 +0000
Message-ID: <51637.c445943116@nixpkgs.nixlore.dev>
In-Reply-To: <51637@nixpkgs.nixlore.dev>
References: <51637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51637#issuecomment-445943116
X-GitHub-Login: nlvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to go ahead and close this pull request.  This is due to Node not being allowed to manage its own native dependencies in the required sandbox mode.  Node2Nix looks to be overly complex and I cannot see the reason to not let advanced programming languages like node, rust, and python manage their own native dependencies.

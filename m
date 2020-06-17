From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/security/acme: unnecessary lego run when lego renew fails
Date: Wed, 17 Jun 2020 16:15:47 +0000
Message-ID: <86184.c645472423@nixpkgs.nixlore.dev>
In-Reply-To: <86184@nixpkgs.nixlore.dev>
References: <86184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86184#issuecomment-645472423
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related issues in Lego to combine `run` and `renew` commands:

- https://github.com/go-acme/lego/issues/216
- https://github.com/go-acme/lego/issues/290
- https://github.com/go-acme/lego/issues/693

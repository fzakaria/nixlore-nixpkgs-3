From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/security/acme: unnecessary lego run when lego renew fails
Date: Thu, 18 Jun 2020 09:50:45 +0000
Message-ID: <86184.c645911436@nixpkgs.nixlore.dev>
In-Reply-To: <86184@nixpkgs.nixlore.dev>
References: <86184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86184#issuecomment-645911436
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also related is [Question: why is lego doing network communication when certificate is not due for renewal?](https://github.com/go-acme/lego/issues/1192)

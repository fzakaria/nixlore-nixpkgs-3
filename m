From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: nginx is required to serve challenge, but does not start without certs
Date: Fri, 11 Mar 2016 22:12:03 +0000
Message-ID: <12655.c195573032@nixpkgs.nixlore.dev>
In-Reply-To: <12655@nixpkgs.nixlore.dev>
References: <12655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12655#issuecomment-195573032
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll have to symlink the certs and unlink when simp_le runs :(

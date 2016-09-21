From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make /var/empty immutable (with chattr +i)
Date: Wed, 21 Sep 2016 08:24:25 +0000
Message-ID: <18365.c248544562@nixpkgs.nixlore.dev>
In-Reply-To: <18365@nixpkgs.nixlore.dev>
References: <18365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18365#issuecomment-248544562
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz I've linked two issues in description of the PR for motivation what issues we fix.

I think it's safe to disable this for containers.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.django_1_8: mark as insecure
Date: Wed, 30 Jan 2019 13:58:24 +0000
Message-ID: <54937.c458952938@nixpkgs.nixlore.dev>
In-Reply-To: <54937@nixpkgs.nixlore.dev>
References: <54937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54937#issuecomment-458952938
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we just delete it from master, and apply this patch to stable?

It's still used by graphite-web. See https://github.com/NixOS/nixpkgs/issues/52679.

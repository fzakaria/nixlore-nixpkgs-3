From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: add basic tests
Date: Thu, 30 Apr 2020 21:01:54 +0000
Message-ID: <85976.rc418286894@nixpkgs.nixlore.dev>
In-Reply-To: <85976.rc414934413@nixpkgs.nixlore.dev>
References: <85976@nixpkgs.nixlore.dev> <85976.rc414934413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85976#discussion_r418286894
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/tests/sample-project/Makefile b/pkgs/build-support/setup-hooks/wrap-gapps-hook/tests/sample-project/Makefile
> @@ -0,0 +1,23 @@
> +PREFIX = $(out)

Thinking about it more, I prefer having it near as well.

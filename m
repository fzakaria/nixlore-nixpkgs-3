From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix 1.55 build on macOS
Date: Mon, 15 Apr 2019 18:23:44 +0000
Message-ID: <59508.rc275487208@nixpkgs.nixlore.dev>
In-Reply-To: <59508.rc275486082@nixpkgs.nixlore.dev>
References: <59508@nixpkgs.nixlore.dev> <59508.rc275486082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59508#discussion_r275487208
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/darwin-1.55-no-system-python.patch b/pkgs/development/libraries/boost/darwin-1.55-no-system-python.patch
> @@ -0,0 +1,45 @@
> +diff --git a/tools/build/src/tools/python.jam b/tools/build/src/tools/python.jam

I see this is consistent with naming of other patches in directory like "cygwin-1.57.0-system-cygwin.patch". So it's fine to leave as is.

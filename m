From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix 1.55 build on macOS
Date: Mon, 15 Apr 2019 18:20:46 +0000
Message-ID: <59508.rc275486082@nixpkgs.nixlore.dev>
In-Reply-To: <59508.patch.3edb8adc0421@nixpkgs.nixlore.dev>
References: <59508@nixpkgs.nixlore.dev> <59508.patch.3edb8adc0421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59508#discussion_r275486082
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/darwin-1.55-no-system-python.patch b/pkgs/development/libraries/boost/darwin-1.55-no-system-python.patch
> @@ -0,0 +1,45 @@
> +diff --git a/tools/build/src/tools/python.jam b/tools/build/src/tools/python.jam

I think this name would read better if it was called "darwin-no-system-python-1.55.patch"

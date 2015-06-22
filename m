From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 1.7.12 -> 1.7.20.1 (update package for CVE patch)
Date: Mon, 22 Jun 2015 23:43:52 +0000
Message-ID: <8463.c114304034@nixpkgs.nixlore.dev>
In-Reply-To: <8463@nixpkgs.nixlore.dev>
References: <8463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8463#issuecomment-114304034
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct me if I'm wrong, but I'm guessing that from version `1.7.12` to `1.7.20.1`, mostly only bug fixes and compatibility fixes have been done. Also, there isn't any software in `nixpkgs` that depends on `jruby`, and I also don't think there are many people using it. And even if there are, I don't think we want to have software with known security vulnerabilities in `nixpkgs`.

That was just my long way of saying that IMO we should just update from `1.7.12` to `1.7.20.1`, rather than adding a new version.

Also IMO, we should remove the `165` or the `17` suffix from the package name, and simply rename it to `jruby`.

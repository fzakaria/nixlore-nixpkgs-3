From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Mon, 26 Feb 2018 21:39:01 +0000
Message-ID: <35543.c368659861@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368659861
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> something new, like `crossBuildInputs`, should be used if you need to explicitly include a cross-compiler whose host is the build-system.

To be clear, `depsBuildBuild` `depsBuildHost` and `depsBuildTarget` all have the compiler's host as the current package's build. They differ in what the compiler's target is (the second axis).

From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc cross-compilation and ghc-musl: notes, issues encountered, progress
Date: Tue, 08 May 2018 13:31:53 +0000
Message-ID: <37522.c387403022@nixpkgs.nixlore.dev>
In-Reply-To: <37522@nixpkgs.nixlore.dev>
References: <37522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37522#issuecomment-387403022
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was my understanding musl-native GHC was blocked on providing a musl-native bootstrap GHC, is that  not a problem?

(resolving this was primarily why I was looking into cross-compiling GHC to musl)

That issue suggests setting `--disable-ld-override` might resolve the issue? Does that work for you?

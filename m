From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Rust: 1.9.0 -> 1.10.0
Date: Sun, 10 Jul 2016 16:42:49 +0000
Message-ID: <16807.c231598329@nixpkgs.nixlore.dev>
In-Reply-To: <16807@nixpkgs.nixlore.dev>
References: <16807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231598329
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny all this was motivated by the understanding that `1.9.0` as the last prebuilt binary we'd use, and we'd bootstrap from source for there. So far fewer versions would need to be changed.

[Long term https://github.com/thepowersgang/mrustc existsly mainly to be able to bootstrap without any pre-built binaries.]

From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does beesd actually work?
Date: Wed, 27 May 2020 05:05:23 +0000
Message-ID: <88955.c634430713@nixpkgs.nixlore.dev>
In-Reply-To: <88955@nixpkgs.nixlore.dev>
References: <88955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88955#issuecomment-634430713
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you very much for the fast and helpful response!

> if you're running a bunch of lxc containers, you'd want to directly mount a shared Nix store into all of their namespaces, so that shared store wouldn't be duplicated (and require deduplication) in the first place.

can you give me a hint how to do that in practice?

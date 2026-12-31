From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-unwrapped.writeSway: init
Date: Thu, 31 Dec 2026 09:05:35 +0000
Message-ID: <609588.c8249615069@nixpkgs.nixlore.dev>
In-Reply-To: <609588@nixpkgs.nixlore.dev>
References: <609588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609588#issuecomment-8249615069
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231090535.aNS7Fp2L8RZURi4oLssZp4zHLebvyciF0bZKKavZPgs@z>

Who is 'We'? I'm a Maintainer too and I think, that's a good idea. Furthermore, none of the concerns you’ve raised here actually apply:
- To begin with, I am not extending `programs.sway` with this. It is simply a new way for users to create and build their sway configurations in a "Nix-style" fashion. Your line of reasoning essentially attacks anyone who uses [`nix-writers`](https://wiki.nixos.org/wiki/Nix-writers)!
- Just because no other compositor has this feature, it doesn’t mean it has to stay that way forever.
- Of course, it can be maintained independently. Anything located in `nixpkgs` can be maintained independently. In reality, no one strictly *needs* `nixpkgs` to add new packages or NixOS modules—yet we continue to expand it. Your argument is circular and proves absolutely nothing. It’s not even worth the dirt under my shoes.

I've reopened this pull request again. Your Behaviour was actually really rude. Please, don't do that again. **Cheers**. :)

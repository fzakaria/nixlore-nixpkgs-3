From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dwarf Fortress updates
Date: Tue, 19 Jan 2016 23:51:36 +0000
Message-ID: <12339.c173026849@nixpkgs.nixlore.dev>
In-Reply-To: <12339@nixpkgs.nixlore.dev>
References: <12339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12339#issuecomment-173026849
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO we don't need it -- adding separate configuration argument for each theme will hurt and why do so when we have a generic argument "give me a theme to use"? DFHack is special here because it adds a separate launch script `dfhack` to the wrapper.

Either way we should document somewhere that `extraPackages` can be used for adding a theme on top. I don't quite know where we should document such things; any ideas?

Feel free to ping me about any parts that you don't get -- I'll be happy to explain (and make them more understandable, if needed).

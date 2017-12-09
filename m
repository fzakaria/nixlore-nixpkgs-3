From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ber_metaocaml: (re)init at 104
Date: Sat, 09 Dec 2017 12:06:59 +0000
Message-ID: <32494.c350455686@nixpkgs.nixlore.dev>
In-Reply-To: <32494@nixpkgs.nixlore.dev>
References: <32494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32494#issuecomment-350455686
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl as a general point if I have some more time in the future would it be better to modify `generic.nix` to also allow building `ber_metaocaml`? There is quite a lot of duplicated logic as it is essentially an ocaml build with some additional patches.

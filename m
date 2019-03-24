From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to write a derivation for a stack application
Date: Sun, 24 Mar 2019 18:38:40 +0000
Message-ID: <57942.c475987134@nixpkgs.nixlore.dev>
In-Reply-To: <57942@nixpkgs.nixlore.dev>
References: <57942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57942#issuecomment-475987134
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildFromStackProject` is intended to be used in interactive development environments, i.e. in `nix-shell`. It's not intended to be used to build stack packages within Nixpkgs.

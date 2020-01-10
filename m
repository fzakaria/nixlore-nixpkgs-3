From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Mermaid and mmdc
Date: Fri, 10 Jan 2020 16:52:57 +0000
Message-ID: <60057.c573115748@nixpkgs.nixlore.dev>
In-Reply-To: <60057@nixpkgs.nixlore.dev>
References: <60057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60057#issuecomment-573115748
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I get `error: attribute 'nodejs-8_x' missing` in `mermaid/default.nix` when I try this. That's despite passing `--nodejs10`. But manually changing `8` to `10` makes it work; I have `mmdc` now. Thank you!

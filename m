From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: `No module named pkg_resources` in develop mode
Date: Wed, 23 May 2018 07:41:44 +0000
Message-ID: <40971.c391251668@nixpkgs.nixlore.dev>
In-Reply-To: <40971@nixpkgs.nixlore.dev>
References: <40971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40971#issuecomment-391251668
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the previous issue with some details on the sudo aspect of the problem. Even with ` sudo -E` I get the error. As a workaround, I run `sudo nix-shell` and it seems ok.

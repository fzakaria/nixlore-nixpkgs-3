From: "nezumi1503" <nezumi1503@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-qt5 fails to build on stable
Date: Sat, 10 Aug 2019 10:22:58 +0000
Message-ID: <65716.c520137594@nixpkgs.nixlore.dev>
In-Reply-To: <65716@nixpkgs.nixlore.dev>
References: <65716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65716#issuecomment-520137594
X-GitHub-Login: nezumi1503
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner Please find my [configuration.nix](https://github.com/NixOS/nixpkgs/files/3488742/configuration.nix.txt) and additional files [emacs.nix](https://github.com/NixOS/nixpkgs/files/3488744/emacs.nix.txt) and [python.nix](https://github.com/NixOS/nixpkgs/files/3488745/python.nix.txt) (with the most of the options unchanged) attached. It could be that printer drivers that I pull from the unstable channel introduce some dependencies that cause the bug. I managed installing fcitx on another computer without problems, indeed.

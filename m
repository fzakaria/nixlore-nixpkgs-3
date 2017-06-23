From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv is not compiled with vaapi support
Date: Fri, 23 Jun 2017 15:34:14 +0000
Message-ID: <26786.c310698099@nixpkgs.nixlore.dev>
In-Reply-To: <26786@nixpkgs.nixlore.dev>
References: <26786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26786#issuecomment-310698099
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the way to fix this issue is to set `mpv.vappiSupport` to true in your nix config, not by removing default arguments from all-packages.nix

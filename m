From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-unwrapped is wrapped?
Date: Thu, 29 Mar 2018 10:38:43 +0000
Message-ID: <38027.c377195565@nixpkgs.nixlore.dev>
In-Reply-To: <38027@nixpkgs.nixlore.dev>
References: <38027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38027#issuecomment-377195565
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, so using nix-shell -p pkg with pkg in stdenv, you might get unexpected results. shouldn't nix see that and tell you, that you won't exactly get what you requested, or allow pkg to override the stdenv stuff(i.e. putting pkgs PATHs in front of stdenvs)?

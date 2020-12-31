From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parallels-guest.nix is broken
Date: Thu, 31 Dec 2020 23:21:04 +0000
Message-ID: <31882.c753224024@nixpkgs.nixlore.dev>
In-Reply-To: <31882@nixpkgs.nixlore.dev>
References: <31882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31882#issuecomment-753224024
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ylluminate That would be quite difficult, as it will really force them to maintain a standalone Nix package, which they have [never done before](https://repology.org/project/prl-tools/versions). But, as another issue (#60077) pointed out, it would be great if they removed all hard-coded paths in their source code.

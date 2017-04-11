From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Accept strings with Nix paths as proper shells
Date: Tue, 11 Apr 2017 12:54:27 +0000
Message-ID: <24786.c293250897@nixpkgs.nixlore.dev>
In-Reply-To: <24786@nixpkgs.nixlore.dev>
References: <24786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786#issuecomment-293250897
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

having a `shellPath` attribute provided by writeScript makes total sense to me, as you are making a script, having its destination known by the user through the `shellPath` attribute or any other sounds reasonable.

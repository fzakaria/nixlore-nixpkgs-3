From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs does not find my home directory on non-nixos (solution: install nscd)
Date: Mon, 16 Jan 2017 04:26:11 +0000
Message-ID: <12335.c272771323@nixpkgs.nixlore.dev>
In-Reply-To: <12335@nixpkgs.nixlore.dev>
References: <12335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12335#issuecomment-272771323
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also getting this issue w/ Nix installed on Ubuntu 16.04. I also am not in /etc/passwd, I am not sure exactly what out company uses for centralized auth. I have tried installing `nscd` with `apt-get` and `libnscd` with Nix, but neither seem to fix the issue.

From: "buffet" <buffet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash sources /etc/bashrc
Date: Tue, 27 Dec 2022 20:03:06 +0000
Message-ID: <16907.c1366148394@nixpkgs.nixlore.dev>
In-Reply-To: <16907@nixpkgs.nixlore.dev>
References: <16907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16907#issuecomment-1366148394
X-GitHub-Login: buffet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add to this: When launching bash from inside `nix develop`, I get `bash: shopt: progcomp: invalid shell option name`, and a lot of stuff breaks (e.g. all readline related functionality).

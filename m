From: "cinemast" <cinemast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop is not installable
Date: Wed, 01 May 2019 11:29:26 +0000
Message-ID: <60533.c488261208@nixpkgs.nixlore.dev>
In-Reply-To: <60533@nixpkgs.nixlore.dev>
References: <60533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60533#issuecomment-488261208
X-GitHub-Login: cinemast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, my bad. I only had channels listed for the root user. After adding the channel to my user account and running `nix-channel --update` I could install it with `nix-env -i joplin-desktop`.

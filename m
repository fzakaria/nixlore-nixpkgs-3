From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a module for Emacs daemon
Date: Tue, 21 Jun 2016 11:44:31 +0000
Message-ID: <16356.c227415793@nixpkgs.nixlore.dev>
In-Reply-To: <16356@nixpkgs.nixlore.dev>
References: <16356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16356#issuecomment-227415793
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That text comes from the modeline: "For information about GNU Emacs and the GNU system, type C-h C-a." 

Running as root worked for me. (I assume it's root, or some default user that's not alice). Try making the test minimalist using icewm just like `firefox.nix`.

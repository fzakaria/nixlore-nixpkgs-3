From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-managed mutable state?
Date: Tue, 01 Dec 2015 20:56:31 +0000
Message-ID: <7420.c161093346@nixpkgs.nixlore.dev>
In-Reply-To: <7420@nixpkgs.nixlore.dev>
References: <7420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7420#issuecomment-161093346
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More radical yet, the Nix store itself is a piece of (heavily controlled) mutable state that can be GC'd.

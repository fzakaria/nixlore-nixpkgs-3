From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option to create shell.nix from nix-shell arguments
Date: Fri, 09 Mar 2018 21:24:36 +0000
Message-ID: <36634.c371949162@nixpkgs.nixlore.dev>
In-Reply-To: <36634@nixpkgs.nixlore.dev>
References: <36634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36634#issuecomment-371949162
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Internally `nix-shell` generates an expression *anyway*, and while it may not be formatted "ideally" this seems like a straightforward option to add.

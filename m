From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some documentation on finding/getting an editor after installation
Date: Mon, 01 May 2017 06:12:38 +0000
Message-ID: <25376.c298292006@nixpkgs.nixlore.dev>
In-Reply-To: <25376@nixpkgs.nixlore.dev>
References: <25376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25376#issuecomment-298292006
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. There is an editor, `nano`.

2. Technically, you can `nix-env -iA vim` or something without editing config, then, if desired, remove the editor from profile when it is installed system-wide.

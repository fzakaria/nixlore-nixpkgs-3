From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs assume files from nix store writable
Date: Mon, 18 Feb 2019 03:51:57 +0000
Message-ID: <55683.c464573477@nixpkgs.nixlore.dev>
In-Reply-To: <55683@nixpkgs.nixlore.dev>
References: <55683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55683#issuecomment-464573477
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "Both 1970 dates and invalid permissions are caused by NixOS being crazy, not Nikola."

That's wrong; it stems from unixfs being stupid.

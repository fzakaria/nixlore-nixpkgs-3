From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs assume files from nix store writable
Date: Thu, 14 Feb 2019 18:59:05 +0000
Message-ID: <55683.c463749087@nixpkgs.nixlore.dev>
In-Reply-To: <55683@nixpkgs.nixlore.dev>
References: <55683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55683#issuecomment-463749087
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some developers refuse to fix such errors: "Both 1970 dates and invalid permissions are caused by NixOS being crazy, not Nikola."

Only solution I see here is that e.g. you provide a patch for the package that takes care of the file permissions. If upstream doesn't want it, it would need to be maintained in Nixpkgs.

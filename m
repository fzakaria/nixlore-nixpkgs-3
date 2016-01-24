From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document conventions around environment.systemPackages
Date: Sun, 24 Jan 2016 00:04:47 +0000
Message-ID: <12575.c174235841@nixpkgs.nixlore.dev>
In-Reply-To: <12575@nixpkgs.nixlore.dev>
References: <12575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12575#issuecomment-174235841
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, I don't usually want things implicitly in scope, and I can't easily take things out of it. Take a multi-user system. Just because the system has a service turned on doesn't mean that all users should get their scope polluted with it. I usually use `nix-shell` to get environments.

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No SSL certificates in nix-shell --pure
Date: Mon, 03 Apr 2023 11:52:07 +0000
Message-ID: <66716.c1494179672@nixpkgs.nixlore.dev>
In-Reply-To: <66716@nixpkgs.nixlore.dev>
References: <66716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66716#issuecomment-1494179672
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any actionable way to fix this except by bundling `cacert` in `curl` whenever on macOS or using SecureTransport.

Can @NixOS/darwin-maintainers chime in and suggest the forward way?

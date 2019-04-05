From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud cannot be downgraded
Date: Fri, 05 Apr 2019 18:12:49 +0000
Message-ID: <59025.c480372562@nixpkgs.nixlore.dev>
In-Reply-To: <59025@nixpkgs.nixlore.dev>
References: <59025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59025#issuecomment-480372562
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as `stateVersion` is apparently only for when manual intervention is required for `nixos-rebuild --upgrade`, not when it is required for `nixos-rebuild --rollback`.

While I'm sad about that, now is not a good time to change this.

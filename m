From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Sun, 02 Apr 2017 07:25:24 +0000
Message-ID: <19703.c290969774@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-290969774
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was asked to not copy all of nextcloud into a writeable location, but rather serve directly from the read only nix store, while providing a separate writeable state directory.

I haven't managed to do that yet (see attempt above).

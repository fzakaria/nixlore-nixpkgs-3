From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wallabag: init
Date: Fri, 01 Feb 2019 14:14:40 +0000
Message-ID: <54863.c459735647@nixpkgs.nixlore.dev>
In-Reply-To: <54863@nixpkgs.nixlore.dev>
References: <54863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54863#issuecomment-459735647
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, it's not from wallabag itself; it was added in the nix package (though not by me): https://github.com/NixOS/nixpkgs/blob/10dbdd30d199146bf9b41c029127ffe7b92caff2/pkgs/servers/web-apps/wallabag/default.nix#L16 and https://github.com/NixOS/nixpkgs/blob/10dbdd30d1/pkgs/servers/web-apps/wallabag/wallabag-data.patch

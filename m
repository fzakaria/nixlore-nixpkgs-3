From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ympd service: init
Date: Tue, 06 Sep 2016 22:14:15 +0000
Message-ID: <18371.c245112983@nixpkgs.nixlore.dev>
In-Reply-To: <18371@nixpkgs.nixlore.dev>
References: <18371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18371#issuecomment-245112983
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkOption` definitions are missing `type` declarations, and it might also be nice for the manual to add `example` declarations.

Nitpick, as localhost is the default `mpd.host`, it might make sense to make the default `mpd.port` to `config.services.mpd.network.port` for better integration with the `mpd` service.

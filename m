From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: fix apply global phpOptions
Date: Tue, 05 Nov 2019 10:30:45 +0000
Message-ID: <72767.r311636201@nixpkgs.nixlore.dev>
In-Reply-To: <72767@nixpkgs.nixlore.dev>
References: <72767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72767#pullrequestreview-311636201
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The same as @aanderse.

I don't see the point in this rename and I think we shouldn't do it.

Maybe it's possible to do if we do a big refactor or something at the same time so we actually gain some more benefits from the module. But as far as I can see from reading the diff here... we don't really change anything that much really...

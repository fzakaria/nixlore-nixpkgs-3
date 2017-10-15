From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] docbook: put DTDs in $out/share/xml instead of $out/xml
Date: Sun, 15 Oct 2017 23:29:00 +0000
Message-ID: <30428.c336749933@nixpkgs.nixlore.dev>
In-Reply-To: <30428@nixpkgs.nixlore.dev>
References: <30428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30428#issuecomment-336749933
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of `share/xml/dtd/docbook`, we might want to use `share/xml/docbook-4.x/dtd` to mirror [docbook5](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix).

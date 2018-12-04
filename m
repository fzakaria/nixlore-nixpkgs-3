From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add AppStream module
Date: Tue, 04 Dec 2018 19:55:33 +0000
Message-ID: <51520.c444235691@nixpkgs.nixlore.dev>
In-Reply-To: <51520@nixpkgs.nixlore.dev>
References: <51520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51520#issuecomment-444235691
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For references, here is an issue on generating the "Collection metadata" for appstream: https://github.com/NixOS/nixpkgs/issues/15932

We can probably disable these by default for now. This is all meta information for software that **hasn't** been installed. They aren't very useful once you have installed the software (you can use .desktop files for that). But eventually we need to index all of these files for GNOME software.

From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: update to version 2.6.3
Date: Sun, 03 Nov 2013 14:09:30 +0000
Message-ID: <1155.c27645188@nixpkgs.nixlore.dev>
In-Reply-To: <1155@nixpkgs.nixlore.dev>
References: <1155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1155#issuecomment-27645188
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, i'm at fault, for adding gst_plugins_bad and setting them to false in all-packages.nix instead of null. memo to self: always do a nix-build before pushing :P

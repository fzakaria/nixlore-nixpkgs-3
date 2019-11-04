From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: delay/remove 4 deprecation warnings
Date: Mon, 04 Nov 2019 18:51:20 +0000
Message-ID: <72260.c549494812@nixpkgs.nixlore.dev>
In-Reply-To: <72260@nixpkgs.nixlore.dev>
References: <72260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72260#issuecomment-549494812
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

those are not used in nixpkgs at all, only as a compat layer.

There is also that `deprecated.nix`, which has lots of to-delete stuff. Here I've tried to delay this "delete deprecated stuff" action.

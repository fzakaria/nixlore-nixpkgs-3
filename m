From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Tue, 21 Apr 2015 10:36:20 +0000
Message-ID: <7357.c94739768@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-94739768
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so the last commit https://github.com/lethalman/nixpkgs/commit/71a6918a75fcaf5b36d64992e8b89a37d49ab310 is the best/easiest thing I could come up with.

If one enables gnome, then the `environment.gnome3.packageSet` will be used for the NM packages.

Now the openconnect plugin shows a decent UI.

Note that the new `networkmanager.basePackages` option is internal.

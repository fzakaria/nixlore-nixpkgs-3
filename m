From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to package gaminganywhere
Date: Wed, 20 Mar 2019 01:19:39 +0000
Message-ID: <56273.c474646192@nixpkgs.nixlore.dev>
In-Reply-To: <56273@nixpkgs.nixlore.dev>
References: <56273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56273#issuecomment-474646192
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok just as for now last update, cleaned up the commits.

Had some file copies that did overwrite symlinks therefor the commit was thousands of lines. Now it's transparent what the changes are.

There are 1 2 lines with absolute Paths that would need to be fixed but apart from that it should be fine and transparent what I had to do to make it work. Most of it seems to me not nixos specific but because I use the newer libs in nixos instead of the bundled old deps.

I guess that can be closed, I probably create a new Issue on their github site, so they maybe can backport parts of it.

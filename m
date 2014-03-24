From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add node-webkit, app runtime based on Chromium and node.js
Date: Mon, 24 Mar 2014 12:10:09 +0000
Message-ID: <1507.c38436586@nixpkgs.nixlore.dev>
In-Reply-To: <1507@nixpkgs.nixlore.dev>
References: <1507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1507#issuecomment-38436586
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker: Now I'm confused about the "not the full one", because the dependencies listed in that ebuild file are almost the same as we already have for our Chromium package. And that are already the dependencies _without_ the bundled ones.

So I'd just base this on an override of the existing Chromium package, similar to how libcef is going to be built or did I miss something?

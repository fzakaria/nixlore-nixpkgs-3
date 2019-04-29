From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: reserve attribute name
Date: Mon, 29 Apr 2019 10:52:29 +0000
Message-ID: <60268.c487535874@nixpkgs.nixlore.dev>
In-Reply-To: <60268@nixpkgs.nixlore.dev>
References: <60268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60268#issuecomment-487535874
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would adding a package named lorri-unstable (alpha/beta) be a solution?

I don’t think that makes any sense. We’ll push lorri into nixpkgs once we think it’s stable enough, until then people can go to the project page, installing it is just a simple `nix-env -i`.

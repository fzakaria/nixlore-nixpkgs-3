From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use mktemp to create temporary files to hold ssh host keys and authorized keys
Date: Tue, 10 Mar 2015 14:47:10 +0000
Message-ID: <6732.c78068496@nixpkgs.nixlore.dev>
In-Reply-To: <6732@nixpkgs.nixlore.dev>
References: <6732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6732#issuecomment-78068496
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would use `/run` instead of `/tmp`. Then you don't have to worry about /tmp races.

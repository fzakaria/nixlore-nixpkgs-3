From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookworm: fixing the executable name
Date: Mon, 13 Apr 2020 21:21:01 +0000
Message-ID: <85150.c613103954@nixpkgs.nixlore.dev>
In-Reply-To: <85150@nixpkgs.nixlore.dev>
References: <85150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85150#issuecomment-613103954
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apps curated in the elementary OS ecosystem have their binary's RDDN for a reason, no namespace collisions. These are graphical applications, so launching them via executable manually with a convenient name isn't that important. I'd much rather communicate to the projects that the meson build system should create a convenience symlink.
For now, any kind of alias a user could setup in their shell would help.

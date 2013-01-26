From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated Mesa to 9.0.2
Date: Sat, 26 Jan 2013 22:42:25 +0000
Message-ID: <277.c12743840@nixpkgs.nixlore.dev>
In-Reply-To: <277@nixpkgs.nixlore.dev>
References: <277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277#issuecomment-12743840
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa update can't go directly to master. Probably stdenv-updates, or maybe x-updates. @edolstra used to be opposed to mesa-9, but that time it was very new. Now I believe we could try it soon in some of these testing branches.

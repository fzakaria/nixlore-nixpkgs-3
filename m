From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Include sound samples in Dirt output
Date: Sun, 07 Jun 2015 05:55:15 +0000
Message-ID: <8179.c109700121@nixpkgs.nixlore.dev>
In-Reply-To: <8179@nixpkgs.nixlore.dev>
References: <8179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8179#issuecomment-109700121
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I didn't realize there was a strong dependency between the two. That eliminates the opportunity to independently GC the expensive one, which was most of the point. Sorry for leading you down the wrong path!

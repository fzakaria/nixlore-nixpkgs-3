From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt4.8: darwin compatibility
Date: Fri, 15 Apr 2016 16:10:14 +0000
Message-ID: <14705.c210523799@nixpkgs.nixlore.dev>
In-Reply-To: <14705@nixpkgs.nixlore.dev>
References: <14705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14705#issuecomment-210523799
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @vbgl! I added that change to `platforms` right before opening the PR after scrutinizing the `unix` list and somehow missing `darwin`. More eyes, fewer bugs.

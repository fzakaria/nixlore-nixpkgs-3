From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add oxygen-gtk3.
Date: Fri, 29 Aug 2014 13:09:21 +0000
Message-ID: <3829.c53873019@nixpkgs.nixlore.dev>
In-Reply-To: <3829@nixpkgs.nixlore.dev>
References: <3829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3829#issuecomment-53873019
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess they should be named oxygen-gtk2 and oxygen-gtk3 to match upstream. We could add oxygen_gtk = oxygen-gtk2 for backwards compatibility, but I'm also fine with dropping oxygen_gtk. Unless someone beats me to it, I'll test it and merge over the weekend. Thanks!

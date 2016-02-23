From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular now extremely slow at rendering EPUB documents
Date: Tue, 23 Feb 2016 11:54:39 +0000
Message-ID: <9644.c187669991@nixpkgs.nixlore.dev>
In-Reply-To: <9644@nixpkgs.nixlore.dev>
References: <9644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9644#issuecomment-187669991
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, deleting pictures and styles do not make Okular faster…

After removing Misc/com.apple.ibooks.display-options.xml:

libepub (II):   found item ch80
libepub (II):   parsing guides

But still slow.

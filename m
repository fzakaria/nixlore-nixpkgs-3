From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] burp: new package (backup program)
Date: Sun, 07 Feb 2016 16:19:59 +0000
Message-ID: <10812.c181041799@nixpkgs.nixlore.dev>
In-Reply-To: <10812@nixpkgs.nixlore.dev>
References: <10812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10812#issuecomment-181041799
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The burp website still lists 1.3. as old stable, also some distributions still only have that version in their repo, so I think still keeping that version for now makes sense, although I do not know how widespread the usage is. Probably rather low.
If keeping librsync 0.9 causes issues, I think it can be removed.

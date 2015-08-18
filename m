From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeglut: 2.8.1 -> 3.0.0 (and some cleanup)
Date: Tue, 18 Aug 2015 12:44:31 +0000
Message-ID: <9299.c132195165@nixpkgs.nixlore.dev>
In-Reply-To: <9299@nixpkgs.nixlore.dev>
References: <9299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9299#issuecomment-132195165
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can merge to staging instead. That way we get Hydra test building it on darwin and it doesn't get to master immediately (so there's more time to fix potential darwin problems).

From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradient: skip tests broken by libgit2 1.9.8
Date: Fri, 01 Jan 2027 04:11:59 +0000
Message-ID: <610028.c8272781176@nixpkgs.nixlore.dev>
In-Reply-To: <610028@nixpkgs.nixlore.dev>
References: <610028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610028#issuecomment-8272781176
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

staging-next currently has libgit2 1.9.8, and will reach master within a week or so. can you send this fix to there (or straight to master, it's fine if it's not broken yet) and then we'll backport to 26.11?

From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [backport] corebird: drop discontinued package and replace with cawbird
Date: Wed, 02 Oct 2019 22:30:39 +0000
Message-ID: <70287.c537708628@nixpkgs.nixlore.dev>
In-Reply-To: <70287@nixpkgs.nixlore.dev>
References: <70287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70287#issuecomment-537708628
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I thought that reverting the merge of #70168, then fixing it with the alias and release notes and merging it again, might be clenaer then just creating a 2nd PR.

But if I have your ok for just doing the fixes in an additional PR I'll go for that.

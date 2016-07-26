From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang_35 doesn't build with nixpkgs head
Date: Tue, 26 Jul 2016 08:14:51 +0000
Message-ID: <15974.c235193892@nixpkgs.nixlore.dev>
In-Reply-To: <15974@nixpkgs.nixlore.dev>
References: <15974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15974#issuecomment-235193892
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clang 3.5 is required for running the Terra compiler, so removing Clang 3.5 does have wider ranging repercussions.

I'd be happy for my horrible patch to be merged (I can submit a PR if you want). I've not had any problems personally using this version of Clang. I'm not invested enough to implement a proper fix though :)

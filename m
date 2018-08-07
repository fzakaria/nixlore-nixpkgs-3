From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: symlink propagated docs
Date: Tue, 07 Aug 2018 11:41:26 +0000
Message-ID: <44558.c411027631@nixpkgs.nixlore.dev>
In-Reply-To: <44558@nixpkgs.nixlore.dev>
References: <44558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44558#issuecomment-411027631
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping. I just successfully built my whole Linux system on top of this change. I also doubt this version will break anything on Darwin as it now selects `propagateDoc` automagically.

I'd merge.

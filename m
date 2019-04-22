From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sl: use appropriate compiler
Date: Mon, 22 Apr 2019 22:25:06 +0000
Message-ID: <60023.c485573399@nixpkgs.nixlore.dev>
In-Reply-To: <60023@nixpkgs.nixlore.dev>
References: <60023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60023#issuecomment-485573399
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this was broken in https://github.com/NixOS/nixpkgs/pull/59109 (ping @peterhoeg)

I guess the previous fix was a bit simpler (`buildFlags = [ "CC=cc" ];`) but since I already merged it let's leave it at that.

From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sl: use appropriate compiler
Date: Mon, 22 Apr 2019 14:16:11 +0000
Message-ID: <60023.c485429698@nixpkgs.nixlore.dev>
In-Reply-To: <60023@nixpkgs.nixlore.dev>
References: <60023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60023#issuecomment-485429698
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it is simpler to use `$(CC)` instead of gcc, clang or something else.

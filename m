From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libiconv in build inputs leads to subtly broken cflags on Linux
Date: Fri, 28 Oct 2016 07:50:19 +0000
Message-ID: <19895.c256858437@nixpkgs.nixlore.dev>
In-Reply-To: <19895@nixpkgs.nixlore.dev>
References: <19895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19895#issuecomment-256858437
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cherry-picked the commit and tested against my branch -> ok for me, fixed the original problem!

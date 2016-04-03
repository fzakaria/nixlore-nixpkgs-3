From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt4: build with clang on i686 to fix Skype
Date: Sun, 03 Apr 2016 13:46:11 +0000
Message-ID: <14339.c204980076@nixpkgs.nixlore.dev>
In-Reply-To: <14339@nixpkgs.nixlore.dev>
References: <14339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14339#issuecomment-204980076
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, you are right -- at least `PyQt` doesn't build for `i686` with this patch (sorry for not noticing earlier, good that we haven't merged this). I suppose we don't want to fix all potential problems.

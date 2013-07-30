From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MicroGNUEmacs, a.k.a. MG
Date: Tue, 30 Jul 2013 16:25:36 +0000
Message-ID: <790.c21803438@nixpkgs.nixlore.dev>
In-Reply-To: <790@nixpkgs.nixlore.dev>
References: <790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/790#issuecomment-21803438
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zefhemel: Thanks! One more thing, I'm not familiar with that patch format (I'm used to unified diff; diff -u ...). '!' means a changed line, right? So it means that the configure script looking for things in /usr/? If so, I think it should be removed, because builds should not look in /usr/.

Hm, would you mind making the patch with diff -u? :-)

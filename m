From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: pass --enable-readline when interactive mode is enabled
Date: Tue, 17 May 2016 07:35:33 +0000
Message-ID: <15502.c219641478@nixpkgs.nixlore.dev>
In-Reply-To: <15502@nixpkgs.nixlore.dev>
References: <15502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15502#issuecomment-219641478
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra `closure-size` fallout was my initial guess, but I'm not sure what precisely is going on here. Adding `--enable-readline` definitely did the trick, though.

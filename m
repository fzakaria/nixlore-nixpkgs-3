From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch6: refactor plugins
Date: Fri, 17 Aug 2018 08:56:29 +0000
Message-ID: <44339.c413802481@nixpkgs.nixlore.dev>
In-Reply-To: <44339@nixpkgs.nixlore.dev>
References: <44339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44339#issuecomment-413802481
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 perhaps its this https://github.com/NixOS/nixpkgs/pull/44389/files#diff-2d12e9f116784c475c19d55f07fee064L22

Previously when using es6 your if statement was not using the es5 branch so the security manager was disabled, now it is not.

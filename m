From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow /niximpure/impure.sh impurity, only for users wanting it
Date: Thu, 27 Dec 2012 23:03:56 +0000
Message-ID: <229.c11720799@nixpkgs.nixlore.dev>
In-Reply-To: <229@nixpkgs.nixlore.dev>
References: <229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229#issuecomment-11720799
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want we can name all this differently. It can't be part of the preHook, because at that stage the PATH isn't set. And it specifically sources a path out of the /nix/store, hence the word 'impure'.

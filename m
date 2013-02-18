From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add "auto-complete-clang-async" mode
Date: Mon, 18 Feb 2013 12:10:41 +0000
Message-ID: <315.c13719106@nixpkgs.nixlore.dev>
In-Reply-To: <315@nixpkgs.nixlore.dev>
References: <315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315#issuecomment-13719106
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, can not.
"auto-complete-clang-async" is just a source for "auto-complete" mode anyway, to use it both should be in Emacs's load-path.
And add "auto-complete" to buildInputs does not seem reasonable to me, since it's really a runtime dependencies. 
Last question, should I add `rev = "268f72799751b17085f8cbde35b47e170a2a01c0";`(the commit I test) to this git package?

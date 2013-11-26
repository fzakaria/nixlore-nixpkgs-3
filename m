From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate replacing makeWrapper shell script with an executable
Date: Tue, 26 Nov 2013 00:31:46 +0000
Message-ID: <1263.c29257160@nixpkgs.nixlore.dev>
In-Reply-To: <1263@nixpkgs.nixlore.dev>
References: <1263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1263#issuecomment-29257160
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've previously looked briefly at using binary wrappers, and there are a few advantages;
- removes the dependency on bash/dash  
- a binary wrapper can be used as an interpreter (so you can wrap things like the perl interpreter and it will still work in #! lines)
- provide a convenient hook for tracing

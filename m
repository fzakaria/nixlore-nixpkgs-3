From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modified `findInputs` breaks backward compatibility
Date: Sun, 27 Aug 2017 20:38:39 +0000
Message-ID: <28600.c325223269@nixpkgs.nixlore.dev>
In-Reply-To: <28600@nixpkgs.nixlore.dev>
References: <28600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28600#issuecomment-325223269
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Ah indeed you're right, I conflated `findInputs` with the documented `propagatedBuildInputs` in https://nixos.org/nixpkgs/manual/index.html 

Anyway, it seems I'm using internal stuff, is there an appropriate means to find dependent derivations that is "public facing and stable"?

From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a bindAttrs to lib
Date: Tue, 26 Mar 2019 23:31:10 +0000
Message-ID: <58205.c476894493@nixpkgs.nixlore.dev>
In-Reply-To: <58205@nixpkgs.nixlore.dev>
References: <58205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58205#issuecomment-476894493
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually mapAttrs' should probably be replaced at the calling site.
To be honest, I don't quite understand why nameValuePair exists in the first place.
Is there a reason to prefer { name = ...; value = ... } over { ... = ... }?

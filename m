From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.ldap is broken
Date: Tue, 05 May 2020 20:53:38 +0000
Message-ID: <86305.c624300340@nixpkgs.nixlore.dev>
In-Reply-To: <86305@nixpkgs.nixlore.dev>
References: <86305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86305#issuecomment-624300340
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to pass on this one. I don't maintain an LDAP server by myself, and if both the test is broken and the module itself needs some serious hacks to get it to barely work, we might think about just dropping the module alltogether, and having the very few users using it implement it the way they deem fit for their usecase.

It's better than shipping a broken test and a module no-one knows how to get to work.

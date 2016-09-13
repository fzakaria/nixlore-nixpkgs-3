From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: db is broken on darwin on staging
Date: Tue, 13 Sep 2016 04:58:09 +0000
Message-ID: <18549.c246574079@nixpkgs.nixlore.dev>
In-Reply-To: <18549@nixpkgs.nixlore.dev>
References: <18549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18549#issuecomment-246574079
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would the cxxSupport change you mentioned use gcc to compile db rather than clang?

Nope, it just turns off the c++ part of the bdb library, which will break downstream c++ consumers

> (I'm sorry for the noise in this thread, it's clearly unrelated to libiconv and we should probably move it to a new issue.)

That's why we're here now!

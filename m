From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyrus-sasl: Add saslauthd service and LDAP support
Date: Fri, 09 Jun 2017 16:55:01 +0000
Message-ID: <26419.c307442550@nixpkgs.nixlore.dev>
In-Reply-To: <26419@nixpkgs.nixlore.dev>
References: <26419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26419#issuecomment-307442550
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump ? The linux builds fail are due to cyrus-sasl causing a rebuild for lots of stuff, which causes the build to timeout. The Darwin fail, I'm not too sure what it is about.

> error: i686-linux is required to build /nix/store/4kwi00qj6b9m14sqbd1gvp2s7p89c868-cyrus-sasl-2.5.10.drv, but I am a x86_64-darwin

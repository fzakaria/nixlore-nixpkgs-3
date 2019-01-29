From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 3.2.4 -> 3.3
Date: Tue, 29 Jan 2019 11:41:15 +0000
Message-ID: <54635.c458509698@nixpkgs.nixlore.dev>
In-Reply-To: <54635@nixpkgs.nixlore.dev>
References: <54635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54635#issuecomment-458509698
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then it's weird that not even glibc builds here: [#54870 (comment)](https://github.com/NixOS/nixpkgs/issues/54870#issuecomment-458449037) (I can reproduce that)

That **is** weird.  I thought I must have been mistaken but nope glibc builds fine here, and indeed the glibc for my currently booted system was built w/bison 3.3.1.  Strange.  Well it may need to be reverted if goes beyond the one issue, sorry about that!

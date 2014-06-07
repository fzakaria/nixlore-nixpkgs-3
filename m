From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add MacVim
Date: Sat, 07 Jun 2014 20:11:06 +0000
Message-ID: <2856.c45419940@nixpkgs.nixlore.dev>
In-Reply-To: <2856@nixpkgs.nixlore.dev>
References: <2856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2856#issuecomment-45419940
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are a couple vim snippets to test the interfaces:

```
:python print "Hello from Python"
:ruby print "Hello from Ruby"
:lua print("Hello from Lua")
:perl VIM::Msg("Hello from Perl")
:tcl ::vim::beep
```

From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: remove unused build inputs, drop wrapper
Date: Sun, 18 Nov 2018 14:47:42 +0000
Message-ID: <47724.c439698307@nixpkgs.nixlore.dev>
In-Reply-To: <47724@nixpkgs.nixlore.dev>
References: <47724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47724#issuecomment-439698307
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure which revision this web version shows, perhaps the master branch. However, the packaged `0.8.1` version relies on `dmenu` as shown below.

```
$ git clone git://git.suckless.org/st
$ cd st
$ git checkout 0.8.1
$ grep dmenu st.1
Launch dmenu to enter a unicode codepoint and send the corresponding glyph
```

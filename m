From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Add (optional) license white/blacklisting
Date: Thu, 22 Jan 2015 08:00:10 +0000
Message-ID: <5892.c70983881@nixpkgs.nixlore.dev>
In-Reply-To: <5892@nixpkgs.nixlore.dev>
References: <5892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5892#issuecomment-70983881
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just jumping in here.

"If I both black- and whitelist GPLv3, is it allowed or not?" -> That's a configuration error that can be caught by an assertion (i.e. it's not allowed).

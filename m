From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request for Zoneminder
Date: Sun, 11 Jan 2015 17:15:11 +0000
Message-ID: <5005.c69501978@nixpkgs.nixlore.dev>
In-Reply-To: <5005@nixpkgs.nixlore.dev>
References: <5005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5005#issuecomment-69501978
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gaaah! zoneminder is really fighting back on the idea of having separate (read-only) package data and mutable service state.

It is really tempting to just rebuild the whole thing with `--prefix=/usr`...

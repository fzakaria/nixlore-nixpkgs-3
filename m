From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: package build troubles
Date: Tue, 23 Jan 2018 09:52:03 +0000
Message-ID: <31896.c359737322@nixpkgs.nixlore.dev>
In-Reply-To: <31896@nixpkgs.nixlore.dev>
References: <31896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31896#issuecomment-359737322
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is hard to reproduce for an outsider. I cloned to repo and tried it on current master, but it started to compile rustc from scratch which is definitively not the case for vanilla master. I think there is too much going on in airalab-channels.

Please try to provider a smaller example that reproduces the error precisely.

An improved bug report will help the maintainers to fix the problem. Thanks :-)

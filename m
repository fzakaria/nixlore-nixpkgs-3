From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake default install prefix is wrong
Date: Wed, 22 Mar 2017 19:09:40 +0000
Message-ID: <24215.c288507499@nixpkgs.nixlore.dev>
In-Reply-To: <24215@nixpkgs.nixlore.dev>
References: <24215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24215#issuecomment-288507499
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we're "encouraging" anything by fixing that path. I use this for testing the installation procedure of a project while working in qtcreator. I don't plan to use this for "permanent" installs.

I don't think we should make tools more difficult to use as a way to "help" users. If we want maximum "help" we might as well inject startup code in all dev tools that abort execution unless there is an indication in the environment that it is being run under nix-build or nix-shell...

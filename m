From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] a single version attribute for expressions previously using "majorVersion"
Date: Sat, 03 Mar 2018 17:28:41 +0000
Message-ID: <36168.c370164834@nixpkgs.nixlore.dev>
In-Reply-To: <36168@nixpkgs.nixlore.dev>
References: <36168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36168#issuecomment-370164834
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Is it too early to use that feature in nixpkgs?

Probably `splitVersion` should be used instead of `lib.splitString "."` as soon as nix-2.0 (which has already been released and has the builtin `splitVersion`) is the default in nixpkgs.

Edited: https://github.com/NixOS/nixpkgs/pull/34636 has just been merged.

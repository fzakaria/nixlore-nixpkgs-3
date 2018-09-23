From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Sun, 23 Sep 2018 18:09:59 +0000
Message-ID: <47222.c423835740@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-423835740
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig proposed the following patch on irc:

https://gist.githubusercontent.com/aszlig/c3883b5f193ae238d5ab3cfc227a66fb/raw/051de4484ac7b3f979320cfa64142b56bb60af7f/auto-patchelf.patch

I will combine this with the stdenv's native isElf patch later.

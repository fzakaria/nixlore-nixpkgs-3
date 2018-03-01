From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compiling native gcc for AArch64 fails with "unable to emulate HF" error
Date: Thu, 01 Mar 2018 22:57:58 +0000
Message-ID: <35106.c369760522@nixpkgs.nixlore.dev>
In-Reply-To: <35106@nixpkgs.nixlore.dev>
References: <35106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35106#issuecomment-369760522
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 So just wrapping the successfully-built `build != host == target` compiler fails? That is not bad / at least no regression.

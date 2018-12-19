From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling LLVM fails because llvm-tblgen must be run.
Date: Wed, 19 Dec 2018 08:04:35 +0000
Message-ID: <39170.c448504228@nixpkgs.nixlore.dev>
In-Reply-To: <39170@nixpkgs.nixlore.dev>
References: <39170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39170#issuecomment-448504228
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed in https://github.com/NixOS/nixpkgs/pull/52031
However you will still have a problem, when your buildsystem relies on `llvm-config`.

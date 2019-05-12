From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldc checkPhase fails
Date: Sun, 12 May 2019 07:22:39 +0000
Message-ID: <61316.c491571837@nixpkgs.nixlore.dev>
In-Reply-To: <61316@nixpkgs.nixlore.dev>
References: <61316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61316#issuecomment-491571837
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I was wrong. I guess the problem is the switch to llvm 7 from llvm 5 as a default.
I will try it out and follow up with a PR if everything works.

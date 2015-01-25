From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation regression due to CC and CXX being set
Date: Sun, 25 Jan 2015 15:27:39 +0000
Message-ID: <5949.c71377285@nixpkgs.nixlore.dev>
In-Reply-To: <5949@nixpkgs.nixlore.dev>
References: <5949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5949#issuecomment-71377285
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compiling, the native and cross compilers usually have to coexist. That's
why I asked why setting CC/CXX started to be required.

What was the problem solved by setting CC/CXX?

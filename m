From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] torch: add expression for Torch7 the machine-learning framework
Date: Mon, 21 Mar 2016 18:47:29 +0000
Message-ID: <13913.c199421709@nixpkgs.nixlore.dev>
In-Reply-To: <13913@nixpkgs.nixlore.dev>
References: <13913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13913#issuecomment-199421709
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One final suggestion: add the main applications to the top-level package set, to improve discoverability. As far as I can tell, trepl is the only one that works; what about exposing it as `torch-repl` (or even use the original attrname, whatever works)?

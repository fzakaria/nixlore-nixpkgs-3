From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Mon, 12 Sep 2016 19:16:48 +0000
Message-ID: <18380.c246459620@nixpkgs.nixlore.dev>
In-Reply-To: <18380@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#issuecomment-246459620
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes 

> ```
> let a = x: 1; b = y: 1; in [ (a == a) (a == b) ]
> [ false false ]
> ```
> 
> Maybe I am missing something obvious here?

Hum … Last time I tried that the result was `[ true false ]`.  Maybe this is a regression in the Nix language. (@edolstra ?)

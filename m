From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sbcl as installed cannot dynamically load libraries without modifying environment
Date: Mon, 09 Feb 2015 19:04:58 +0000
Message-ID: <6206.c73568677@nixpkgs.nixlore.dev>
In-Reply-To: <6206@nixpkgs.nixlore.dev>
References: <6206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6206#issuecomment-73568677
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, good point; so if I want to use libssl from an sbcl application, I make a nix package to build it?

How do other dynamic languages manage loading DLLs?

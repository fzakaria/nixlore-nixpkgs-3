From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a bindAttrs to lib
Date: Tue, 26 Mar 2019 04:58:54 +0000
Message-ID: <58205.c476475903@nixpkgs.nixlore.dev>
In-Reply-To: <58205@nixpkgs.nixlore.dev>
References: <58205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58205#issuecomment-476475903
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Profiling needs to be done, I have a feeling `bindAttrs` could be much more inefficient, especially if we make everything use it.

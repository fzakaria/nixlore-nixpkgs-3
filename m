From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox: fails to start VMs, "Kernel driver not accessible"
Date: Tue, 17 Dec 2019 01:11:47 +0000
Message-ID: <75808.c566328891@nixpkgs.nixlore.dev>
In-Reply-To: <75808@nixpkgs.nixlore.dev>
References: <75808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75808#issuecomment-566328891
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this is an instance of NixOS/nixops#370.
Removing virtualbox from my user environment resolved it.

I wonder whether some kind of detection feature should be implemented to avoid this.

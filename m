From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Sun, 29 Dec 2024 15:40:08 +0000
Message-ID: <69414.c2564762162@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-2564762162
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn, I was not aware of this ticket until now, nor was I aware of @fpletz work. I have been working hard on python-nixos-nspawn for quite some time, and I have almost completed the declarative container support.

In terms of upstreaming, I have had #216025 open for almost 2 years now, with no progress. I did discover the work on switch-to-configuration-ng recently, and will eventually have to adapt it to support the imperative containers, but that PR I have is still in a good state and I have been running it on my own systems since I implemented it.

@fpletz could we sync up at some point? I will need to read your repo, but it's likely I have duped a ton of work. I ported @Ma27 's old test suite into my repo, and just today got the entire lot passing (commit pending). 

python-nixos-nspawn is generally in a good state. I was planning to write docs over the next few weekends then publish something on discourse.

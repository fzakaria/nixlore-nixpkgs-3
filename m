From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudfoundry-cli: fix build on multiple platforms, notably darwin. also bump -> 6.41.0
Date: Thu, 20 Dec 2018 22:54:54 +0000
Message-ID: <52519.c449162062@nixpkgs.nixlore.dev>
In-Reply-To: <52519@nixpkgs.nixlore.dev>
References: <52519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52519#issuecomment-449162062
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think I've done what you want, but I'll note that I wasn't the one that added these things originally, despite what git annotate might tell you. I think I will be unticking "allow edits from maintainers" in future as it is so confusing.

Again, I'd appreciate it if you didn't squash these commits as I'll be looking to cherry pick the most straightforward platform-fixing commit for stable.

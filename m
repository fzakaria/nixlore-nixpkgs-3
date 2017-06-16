From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipmiview: KVM console doesn't work
Date: Fri, 16 Jun 2017 14:57:07 +0000
Message-ID: <26650.c309048468@nixpkgs.nixlore.dev>
In-Reply-To: <26650@nixpkgs.nixlore.dev>
References: <26650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26650#issuecomment-309048468
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If LD_LIBRARY_PATH is the problem, then it should be possible to see failed attempts to load a library in the output of strace. I cannot do this, as I have no access to ipmi hardware.

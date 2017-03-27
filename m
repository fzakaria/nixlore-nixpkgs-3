From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is linuxPackages.perf dependable on non-NixOS hosts?
Date: Mon, 27 Mar 2017 10:39:58 +0000
Message-ID: <24382.c289417067@nixpkgs.nixlore.dev>
In-Reply-To: <24382@nixpkgs.nixlore.dev>
References: <24382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24382#issuecomment-289417067
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be safe, at least in theory. There aren't (or at least shouldn't be) any userspace-kernel interfaces that aren't stable. Or at least Linus shouts at people who try to break any interface. :)

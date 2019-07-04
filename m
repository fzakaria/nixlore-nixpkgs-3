From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yder: init at 1.4.5
Date: Thu, 04 Jul 2019 20:50:27 +0000
Message-ID: <64156.c508574402@nixpkgs.nixlore.dev>
In-Reply-To: <64156@nixpkgs.nixlore.dev>
References: <64156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64156#issuecomment-508574402
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you've got a point. But I'm so close ;) Got all the linker errors fixed and now only the test is remaining. I think I fixed that now.

I'll split my fixes and upstream those patches ASAP.
When it at least builds on darwin, other people can provide upstream with feedback whether it reliably works. Maybe even Nix on Darwin users.

From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpc: 0.35 -> 0.36
Date: Fri, 08 Nov 2019 13:18:37 +0000
Message-ID: <73000.c551779171@nixpkgs.nixlore.dev>
In-Reply-To: <73000@nixpkgs.nixlore.dev>
References: <73000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73000#issuecomment-551779171
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know if this bug also affects 0.34?

At least the spurious assert which caused the uninitialized access
was there in 0.34. I’m also certain the issue is present with the
ncmpc in 19.03 and 19.09 because I kept being annoyed by it. ;-)

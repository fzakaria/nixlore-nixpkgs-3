From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: downgrade mkl to 2019.4 due to confirmed bug
Date: Tue, 17 Dec 2019 18:30:22 +0000
Message-ID: <75611.c566690108@nixpkgs.nixlore.dev>
In-Reply-To: <75611@nixpkgs.nixlore.dev>
References: <75611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75611#issuecomment-566690108
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to punt this, I've added the workaround [to the pytorch tests, here](https://github.com/NixOS/nixpkgs/pull/75827/files#diff-84b29016f8c93846ea69f3885d709770R235).

I guess the release cycle is long enough that we can simply wait (`unstable` only offers up unstable packages, after all). It looks like someone just confirmed today that [the download link has been fixed](https://software.intel.com/en-us/forums/intel-math-kernel-library/topic/841834). ~I'll try to convert this issue into an update request.~ I'll just close this issue for the time being.

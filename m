From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: downgrade mkl to 2019.4 due to confirmed bug
Date: Fri, 13 Dec 2019 23:49:45 +0000
Message-ID: <75611.c565652504@nixpkgs.nixlore.dev>
In-Reply-To: <75611@nixpkgs.nixlore.dev>
References: <75611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75611#issuecomment-565652504
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should only be a problem on the unstable channel. On release-19.09 we have mkl-2019.3, which should not have that problem? On the intel home page there is mkl 2020 mentioned (https://software.intel.com/en-us/articles/intel-math-kernel-library-release-notes-and-new-features). I think we should try with upgrading first.

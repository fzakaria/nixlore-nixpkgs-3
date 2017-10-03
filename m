From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Tue, 03 Oct 2017 04:31:37 +0000
Message-ID: <29661.c333736025@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-333736025
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing is that specifying llvm as a dependency for a cling expression doesn't bring in the llvm source. Only the headers and shared objects. I wonder if there's plans to address "source" packages.

However it looks like cling uses it down llvm fork and branch with special patches for cling.

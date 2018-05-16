From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proposal/idea: setup-hook that scans for "unexpected" NT_GNU_ABI_TAG values
Date: Wed, 16 May 2018 19:07:34 +0000
Message-ID: <40578.c389631739@nixpkgs.nixlore.dev>
In-Reply-To: <40578@nixpkgs.nixlore.dev>
References: <40578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40578#issuecomment-389631739
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a quick glance, vast majority (or perhaps all) of the 2.6.x ones in your gist are just prebuilt binaries and not nixpkgs-compiled ones, presumably just compiled against old glibc of whatever distro the upstream uses. Nothing that can be done there.

So it still seems to me that Qt is the only software in existence that ever sets this ABI tag manually.

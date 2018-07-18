From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add missing version numbers
Date: Wed, 18 Jul 2018 20:57:28 +0000
Message-ID: <43717.c406071966@nixpkgs.nixlore.dev>
In-Reply-To: <43717@nixpkgs.nixlore.dev>
References: <43717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43717#issuecomment-406071966
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's solved by `nix-env -u --leq` which you need to use anyway to ever get updates when the package's dependencies update.

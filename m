From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nori, nori-cli: init at 1.3.5
Date: Wed, 16 Dec 2026 17:14:39 +0000
Message-ID: <585652.rc4950046947@nixpkgs.nixlore.dev>
In-Reply-To: <585652.patch.806e78997eab@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev> <585652.patch.806e78997eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652#discussion_r4950046947
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216171439.z-AElfSx0sLL4BE000frjgJW9B2hE9_YTF5ePz8Hm0Q@z>

> diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix

If this is truely just a copy of the upstream file, its better to use cargoHash instead of a cargoLock file.

I mentioned this in my last review, but you didnt answer to that, probably missed it.

Same goes for the other package of course.

So is there a reason this needs to be a cargo.lock file?

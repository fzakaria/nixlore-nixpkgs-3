From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: make language plugins optional
Date: Thu, 18 Feb 2016 21:14:22 +0000
Message-ID: <13092.c185925375@nixpkgs.nixlore.dev>
In-Reply-To: <13092@nixpkgs.nixlore.dev>
References: <13092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13092#issuecomment-185925375
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I've gone ahead and added a commit for that. Can you explain something to me? `pync` is only supported on Darwin, so how am I able to inherit it from the pythonPackages attribute set, pass it through callPackage and build weechat successfully on Linux? I tried installing `pync` itself, and it fails as I expected, but weechat is the same as before.

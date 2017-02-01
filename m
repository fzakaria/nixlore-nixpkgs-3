From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Wed, 01 Feb 2017 16:32:57 +0000
Message-ID: <22241.c276706581@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-276706581
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar yeah I believe the reverse is also true for the 32 bit library.  It doesn't break anything, but it causes warnings in loader debug, so I'll remove the manifests for the other arch when I get around to testing i686.

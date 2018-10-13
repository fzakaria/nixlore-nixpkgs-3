From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vulkan-loader` doesn't build and breaks nixos-19.03pre155110.60ae563293e
Date: Sat, 13 Oct 2018 10:19:28 +0000
Message-ID: <48311.c429528694@nixpkgs.nixlore.dev>
In-Reply-To: <48311@nixpkgs.nixlore.dev>
References: <48311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48311#issuecomment-429528694
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this as well. It seems vulkan-headers was auto-updated in https://github.com/NixOS/nixpkgs/pull/47702 but vulkan-loader was not updated to match.

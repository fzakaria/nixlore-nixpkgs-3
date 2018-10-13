From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vulkan-loader` doesn't build and breaks nixos-19.03pre155110.60ae563293e
Date: Sat, 13 Oct 2018 13:10:45 +0000
Message-ID: <48311.c429540729@nixpkgs.nixlore.dev>
In-Reply-To: <48311@nixpkgs.nixlore.dev>
References: <48311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48311#issuecomment-429540729
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just checked both packages. We might get away with just removing the assertion as it seems not to hold in general. It was only added in the last version bump.

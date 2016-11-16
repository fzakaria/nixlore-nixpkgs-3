From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Wed, 16 Nov 2016 15:49:32 +0000
Message-ID: <19023.c260981337@nixpkgs.nixlore.dev>
In-Reply-To: <19023@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#issuecomment-260981337
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's update with systemd services. I don't have time to finish tests right now, i will use this version locally to test it and remove any bugs. I removed calico network policy, as it was complex and problematic, if someone wants, it can be integrated later. I will intergrate it with trireme network policy(https://github.com/aporeto-inc/trireme).

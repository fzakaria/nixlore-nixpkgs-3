From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd service: Move mutable configs to /var
Date: Fri, 18 Dec 2015 18:53:36 +0000
Message-ID: <11809.c165869995@nixpkgs.nixlore.dev>
In-Reply-To: <11809@nixpkgs.nixlore.dev>
References: <11809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11809#issuecomment-165869995
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like a similar distinction to `mutableUsers`. I could envision wanting to impose a declarative configuration on `libvirtd`, but I could also envision people wanting to allow mutability in it. The current PR is allowing the mutability, but is there a good way to just turn off the mutable features and specify those things ahead of time in a NixOS module? Will libvirtd deal gracefully with attempted modifications failing?

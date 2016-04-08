From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_grsec.kernelHeaders: fix build
Date: Fri, 08 Apr 2016 13:10:40 +0000
Message-ID: <14530.c207425515@nixpkgs.nixlore.dev>
In-Reply-To: <14530@nixpkgs.nixlore.dev>
References: <14530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14530#issuecomment-207425515
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, one thing that _may_ be required are the plugins, without them I don't know how the PaX protections could be extended to cover the modules as well. If I was owned because of missing protections in an out-of-tree module I'd be a sad panda.

@wizeman @thoughtpolice may know more about this

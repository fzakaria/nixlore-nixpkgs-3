From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox: add swap file
Date: Fri, 15 Mar 2019 18:53:17 +0000
Message-ID: <57557.c473403747@nixpkgs.nixlore.dev>
In-Reply-To: <57557@nixpkgs.nixlore.dev>
References: <57557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57557#issuecomment-473403747
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> though I think 2Gb should be enough. 

I agree, and believe it's generally better to give VMs only a small amount of local swap space.
If they use more than that you can assign them more memory, that's what ballooning and overcommiting are for...

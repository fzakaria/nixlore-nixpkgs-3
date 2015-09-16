From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 15.09 UEFI install fails to boot with Nvidia (nouveau)
Date: Wed, 16 Sep 2015 22:28:11 +0000
Message-ID: <9893.c140912072@nixpkgs.nixlore.dev>
In-Reply-To: <9893@nixpkgs.nixlore.dev>
References: <9893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9893#issuecomment-140912072
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaik that doesn't prevent the kernel from loading the nouveau module and
breaking on newer cards when trying to modeset for the kernel terminal
buffer.

On Wed, Sep 16, 2015, 15:10 Vladimír Čunát notifications@github.com wrote:

> Actually, our default videoDrivers is [ "ati" "cirrus" "intel" "vesa"
> "vmware" "modesetting" ], so likely no nouveau would be tried.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9893#issuecomment-140909356.

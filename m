From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blueman is missing dependencies and configuration for file transfer
Date: Fri, 20 Nov 2020 17:04:43 +0000
Message-ID: <88108.c731288651@nixpkgs.nixlore.dev>
In-Reply-To: <88108@nixpkgs.nixlore.dev>
References: <88108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88108#issuecomment-731288651
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#63607 is definitely related to this.

It seems like the solution is to have `blueman` depend on the extra functionality.
If the problem is the size of the packages like discussed in #63607 then I'd vouch for having a warning or extra note to the blueman service description that the other services need to be enabled as well.

From: "lewisl9029" <lewisl9029@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with NixOS 15.09 installation on a Hyper-V Generation 2 VM on Windows 10 64-Bit
Date: Wed, 16 Mar 2016 20:38:07 +0000
Message-ID: <13971.c197537778@nixpkgs.nixlore.dev>
In-Reply-To: <13971@nixpkgs.nixlore.dev>
References: <13971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13971#issuecomment-197537778
X-GitHub-Login: lewisl9029
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I did come across that issue as well, but I suspect it was for Generation 1 Hyper-V VMs (since they mentioned Azure). 

I have tried installing on a Generation 1 VM as well, and did not run into these issues, so I assumed https://github.com/NixOS/nixpkgs/issues/9899 has been fixed, and that this is probably a separate issue (that might need a different set of modules to work around?).

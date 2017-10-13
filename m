From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP fails on latest 17.09-small
Date: Fri, 13 Oct 2017 22:28:57 +0000
Message-ID: <30395.c336582295@nixpkgs.nixlore.dev>
In-Reply-To: <30395@nixpkgs.nixlore.dev>
References: <30395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30395#issuecomment-336582295
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this problem.
What I also noticed in my case is a name change of the network device (compared to the previous configuration on 17.03).
Earlier, it was `enp3s0`, now it is `ens3`. 
I am testing nixOS for a server configuration inside a qemu VM.

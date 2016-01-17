From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput synaptics like configuration support
Date: Sun, 17 Jan 2016 20:39:10 +0000
Message-ID: <9920.c172378666@nixpkgs.nixlore.dev>
In-Reply-To: <9920@nixpkgs.nixlore.dev>
References: <9920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9920#issuecomment-172378666
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we have a PR for that work?

@vcunat I appreciate the goal, but making such an abstraction without having it leak seems difficult. Also, consider that the drivers work for overlapping sets of hardware, so if the choice of driver is intentional rather than transparent, maybe there is less need to have the configurations be reusable. Finally, if we get in this now, and somehow mark it unstable/tentative, it should be an excellent foundation for such unified configurations in the future.

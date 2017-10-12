From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Thu, 12 Oct 2017 12:48:25 +0000
Message-ID: <30289.c336123267@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-336123267
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmmmm..  from what I can tell Docker should be the same in unstable and 17.09. I usually cherry-pick it.
I assume your system has configuration similar to what is in the test?

```nix
virtualisation.docker.enable = true;
virtualisation.docker.liveRestore = false;
```

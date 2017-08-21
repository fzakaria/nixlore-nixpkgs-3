From: "dpino" <dpino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ruby built
Date: Mon, 21 Aug 2017 14:58:06 +0000
Message-ID: <28083.c323765967@nixpkgs.nixlore.dev>
In-Reply-To: <28083@nixpkgs.nixlore.dev>
References: <28083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28083#issuecomment-323765967
X-GitHub-Login: dpino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst No, I didn't.

@zimbatm OK, sounds reasonable. In /etc/nixos/configuration.nix, I can see the following:

```
# The NixOS release to be compatible with for stateful data such as databases.
system.stateVersion = "15.09";
```

Likely this system was using 15.09 although as far as I recall I was using 16.03 as nixos channel (which would include the Nov 2015 changes), but perhaps I add the channel and I didn't update or upgrade the system. According to what you said, this seemed to be the issue.

From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anbox not working : session-manager, network connectivity
Date: Tue, 18 Aug 2020 10:43:17 +0000
Message-ID: <79258.c675404760@nixpkgs.nixlore.dev>
In-Reply-To: <79258@nixpkgs.nixlore.dev>
References: <79258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79258#issuecomment-675404760
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 ✘ asbachb@nixos  ~  systemctl status anbox-container-manager.service
...
Aug 18 12:35:22 nixos anbox[706]: You are running the container manager manually which is most likely not
Aug 18 12:35:22 nixos anbox[706]: what you want. The container manager is normally started by systemd or
Aug 18 12:35:22 nixos anbox[706]: another init system. If you still want to run the container-manager
Aug 18 12:35:22 nixos anbox[706]: you can get rid of this warning by starting with the --daemon option.
```

Might that be part of the problem as well?

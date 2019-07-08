From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot set default cpu frequency governor
Date: Mon, 08 Jul 2019 19:28:18 +0000
Message-ID: <64368.c509359470@nixpkgs.nixlore.dev>
In-Reply-To: <64368@nixpkgs.nixlore.dev>
References: <64368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64368#issuecomment-509359470
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue.
In my hardware configuration that entry exists and the governor is set to "powersave" as well (same as in my `configuration.nix`.
But it is not applied.

Unit does not exist:
```sh
$ systemctl status cpufreq.service
Unit cpufreq.service could not be found.
```
```sh
$ systemctl --user status cpufreq.service
Unit cpufreq.service could not be found.
```

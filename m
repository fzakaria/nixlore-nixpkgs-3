From: "probitlabs" <probitlabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding KDE's KTouch typing tutor
Date: Sat, 09 Feb 2019 12:19:26 +0000
Message-ID: <36984.c462039806@nixpkgs.nixlore.dev>
In-Reply-To: <36984@nixpkgs.nixlore.dev>
References: <36984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36984#issuecomment-462039806
X-GitHub-Login: probitlabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Thanks for your hint.
Meanwhile, I can see the package on the web: https://nixos.org/nixos/packages.html#ktouch
Oddly, I cannot detect the packages' existence on terminal:

```
[I] # nix-channel --list
nixos https://nixos.org/channels/nixos-unstable

[I] # nix-channel --update; nix-env -qaP ktouch; nix-env -qaP konsole
unpacking channels...
error: selector 'ktouch' matches no derivations
nixos.kdeApplications.konsole  konsole-18.12.0

[I] # nix-env -iA nixos.kdeApplications.ktouch
error: attribute 'ktouch' in selection path 'nixos.kdeApplications.ktouch' not found
```

Why does that contradiction occur?

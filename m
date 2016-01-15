From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : boot.cleanTmpDir = true makes login impossible
Date: Fri, 15 Jan 2016 06:49:43 +0000
Message-ID: <12375.c171885081@nixpkgs.nixlore.dev>
In-Reply-To: <12375@nixpkgs.nixlore.dev>
References: <12375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12375#issuecomment-171885081
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is I believe

```
├─session-c1.scope
               │ ├─865 /nix/store/qgaf9nh5npba1yk1h7pwrg4l0579djm5-sddm-unwrapped-0.13.0/libexec/sddm-helper --socket /tmp/sddm-auth45e60ed4-fce7-458e-8b77-01cf8dc0c571 --id 2 --start /nix/store/qgaf9nh5npba1yk1h7pwrg4l0579djm5-sddm-unwrapped-0.13.0/bin/sddm-greeter --socket /tmp/sddm-:0-aimaRc --theme /nix/store/0lz139f0mjiqfcfpybv0qw6xvkcd77sl-sddm-0.13.0/share/sddm/themes/maui --user sddm --greeter
```

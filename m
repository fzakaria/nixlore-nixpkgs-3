From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aurelia: Game launch doesn't work
Date: Thu, 31 Dec 2026 13:39:40 +0000
Message-ID: <609712.c8255535458@nixpkgs.nixlore.dev>
In-Reply-To: <609712@nixpkgs.nixlore.dev>
References: <609712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609712#issuecomment-8255535458
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot replicate. I added the game to my account and played just fine.

```
╭╴                                                                                                                                                                                                                              07:36
├╴…/store/6s7a2x4lcw4xfxr3kfmj7h3k09ndpgwc-aurelia-0.8.0/bin 󰌾 
╰╴⮞ ./aurelia install 3257000 
Auto-selected platform: Windows
Queued ...
Downloading:  99.9% overall  2038878777/2039927353 bytes  | depot 3257001:  99.9%   55.34 MiB/s  ETA 00:00:00   
Done.

╭╴                                                                                                                                                                                                                              07:37
├╴…/store/6s7a2x4lcw4xfxr3kfmj7h3k09ndpgwc-aurelia-0.8.0/bin 󰌾 
╰╴⮞ ./aurelia play 3257000                                                                                                                                                                                                        28s
Steam: SCP: Containment Breach 2 uses the Steamworks API; starting Steam for it (`--steam-mode none` launches without)
Launching SCP: Containment Breach 2 ...
Platform: Windows via Proton (experimental)
Running in Steam Linux Runtime 4.0
Finished playing SCP: Containment Breach 2.
```

Did you try the upstream Nix flake?

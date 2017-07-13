From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Thu, 13 Jul 2017 05:01:00 +0000
Message-ID: <24563.c314971246@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-314971246
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the regen'ed `ksmserverrc`:
```
[General]
screenCount=1

[LegacySession: saved at previous logout]
count=0

[Session: saved at previous logout]
clientId1=1016616713d139000149201963200000019770007
clientId2=1016616713d139000149989849800000011240001
clientId3=1016616713d139000149669786100000011540066
clientId4=1016616713d139000149688842600000011670062
clientId5=1016616713d139000149747324100000011310007
clientId6=1016616713d139000149990300700000043820008
clientId7=1016616713d139000149990346500000043820010
clientId8=1016616713d139000149992053900000043820019
count=8
discardCommand1[$e]=rm,$HOME/.config/session/kwin_1016616713d139000149201963200000019770007_1499921072_204041
discardCommand6[$e]=rm,$HOME/.config/session/systemsettings_1016616713d139000149990300700000043820008_1499921071_967431
discardCommand7[$e]=rm,$HOME/.config/session/dolphin_1016616713d139000149990346500000043820010_1499921071_968821
discardCommand8[$e]=rm,$HOME/.config/session/dolphin_1016616713d139000149992053900000043820019_1499921072_24785
program1=kwin_x11
program2=/nix/store/lb5ivz2pq9jfqxji09066k3x34k18c0d-kdeconnect-1.0.3/lib/libexec/kdeconnectd
program3=/run/current-system/sw/bin/keepassxc
program4=/run/current-system/sw/bin/yakuake
program5=/nix/store/3smaq4afn5hvir4bqiw9s26db09mlynz-powerdevil-5.9.5/lib/libexec/org_kde_powerdevil
program6=/run/current-system/sw/bin/systemsettings5
program7=/run/current-system/sw/bin/dolphin
program8=/run/current-system/sw/bin/dolphin
restartCommand1=kwin_x11,-session,1016616713d139000149201963200000019770007_1499921072_204041
restartCommand2=/nix/store/lb5ivz2pq9jfqxji09066k3x34k18c0d-kdeconnect-1.0.3/lib/libexec/kdeconnectd,-session,1016616713d139000149989849800000011240001_1499921071_968090
restartCommand3=/run/current-system/sw/bin/keepassxc,-session,1016616713d139000149669786100000011540066_1499921071_968681
restartCommand4=/run/current-system/sw/bin/yakuake,-session,1016616713d139000149688842600000011670062_1499921071_967253,-name,yakuake
restartCommand5=/nix/store/3smaq4afn5hvir4bqiw9s26db09mlynz-powerdevil-5.9.5/lib/libexec/org_kde_powerdevil,-session,1016616713d139000149747324100000011310007_1499921071_967487
restartCommand6=/run/current-system/sw/bin/systemsettings5,-session,1016616713d139000149990300700000043820008_1499921071_967431
restartCommand7=/run/current-system/sw/bin/dolphin,-session,1016616713d139000149990346500000043820010_1499921071_968821
restartCommand8=/run/current-system/sw/bin/dolphin,-session,1016616713d139000149992053900000043820019_1499921072_24785
restartStyleHint1=0
restartStyleHint2=0
restartStyleHint3=0
restartStyleHint4=0
restartStyleHint5=0
restartStyleHint6=0
restartStyleHint7=0
restartStyleHint8=0
userId1=bill
userId2=bill
userId3=bill
userId4=bill
userId5=bill
userId6=bill
userId7=bill
userId8=bill
wasWm1=true
wasWm2=false
wasWm3=false
wasWm4=false
wasWm5=false
wasWm6=false
wasWm7=false
wasWm8=false
```

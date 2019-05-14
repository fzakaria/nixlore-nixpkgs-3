From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modemmanager systemd service missing?
Date: Tue, 14 May 2019 15:25:48 +0000
Message-ID: <11197.c492286249@nixpkgs.nixlore.dev>
In-Reply-To: <11197@nixpkgs.nixlore.dev>
References: <11197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11197#issuecomment-492286249
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this problem on latest NixOS. I have also `mobile_broadband_provider_info usb-modeswitch usb-modeswitch-data` in NixOS as suggested. I use network manager via `nm-cli`. Also:
```
mmcli -L
error: couldn't find the ModemManager process in the bus
```
I need to manually `sudo systemctl start modem-manager` for things to work.

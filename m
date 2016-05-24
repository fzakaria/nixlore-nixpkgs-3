From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user is broken
Date: Tue, 24 May 2016 19:49:39 +0000
Message-ID: <15653.c221382131@nixpkgs.nixlore.dev>
In-Reply-To: <15653@nixpkgs.nixlore.dev>
References: <15653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15653#issuecomment-221382131
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works here too:

```
[joelmo@jmdesk:~]$ nixos-version 
16.09pre83955.cc41cb3 (Flounder)

[joelmo@jmdesk:~]$ systemctl --user
UNIT                                LOAD   ACTIVE SUB       DES
sys-devices-pci0000:00-0000:00:17.0-ata1-host0-target0:0:0-0:0:
sys-devices-pci0000:00-0000:00:17.0-ata1-host0-target0:0:0-0:0:
```

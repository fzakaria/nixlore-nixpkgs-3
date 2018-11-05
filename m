From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.0.3p1 -> 6.4.0
Date: Mon, 05 Nov 2018 12:23:27 +0000
Message-ID: <48901.c435855999@nixpkgs.nixlore.dev>
In-Reply-To: <48901@nixpkgs.nixlore.dev>
References: <48901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48901#issuecomment-435855999
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

journalctl:
```
ноя 05 15:22:57 NixOS-MTA systemd[1]: Starting opensmtpd.service...
ноя 05 15:22:57 NixOS-MTA systemd[1]: Started opensmtpd.service.
ноя 05 15:22:57 NixOS-MTA smtpd[5451]: info: OpenSMTPD 6.4.0p1 starting
ноя 05 15:22:57 NixOS-MTA smtpd[5451]: smtpd: process ca socket closed
ноя 05 15:22:57 NixOS-MTA systemd[1]: opensmtpd.service: Main process exited, code=exited, status=1/FAILURE
ноя 05 15:22:57 NixOS-MTA systemd[1]: opensmtpd.service: Failed with result 'exit-code'.

```

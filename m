From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service dhparams-init fails
Date: Thu, 09 Mar 2017 14:50:45 +0000
Message-ID: <23508.c285372049@nixpkgs.nixlore.dev>
In-Reply-To: <23508@nixpkgs.nixlore.dev>
References: <23508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23508#issuecomment-285372049
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround for those of us who don't care for dhparams is to do
```
systemd.services.dhparams-init.enable = false;
```

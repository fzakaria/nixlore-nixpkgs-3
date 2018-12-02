From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubikey-manager list fails
Date: Sun, 02 Dec 2018 04:52:24 +0000
Message-ID: <51362.c443481501@nixpkgs.nixlore.dev>
In-Reply-To: <51362@nixpkgs.nixlore.dev>
References: <51362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51362#issuecomment-443481501
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configuring NixOS with
```
services.pcscd.enable = true;
```
fixed it.

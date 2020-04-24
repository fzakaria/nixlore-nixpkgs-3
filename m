From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] FIDO2 luks support
Date: Fri, 24 Apr 2020 11:22:01 +0000
Message-ID: <77826.c618953517@nixpkgs.nixlore.dev>
In-Reply-To: <77826@nixpkgs.nixlore.dev>
References: <77826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77826#issuecomment-618953517
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it does... I use FIDO2 support for it in many places including Microsoft Hello + Bitlocker (Which uses the same extensions as this tool)

 https://support.yubico.com/support/solutions/articles/15000014219-yubikey-5-series-technical-manual#FIDO2hx8dol including the required `hmac-secret` extension https://support.yubico.com/support/solutions/articles/15000027138-yubikey-5-2-3-enhancements-to-fido-2-support

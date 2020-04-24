From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] FIDO2 luks support
Date: Fri, 24 Apr 2020 11:16:04 +0000
Message-ID: <77826.c618951081@nixpkgs.nixlore.dev>
In-Reply-To: <77826@nixpkgs.nixlore.dev>
References: <77826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77826#issuecomment-618951081
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried this but it doesn't work with any of the Yubikeys in the office.

For yubikey 5 it prints:
```
fido2luks credential  "HELLO"
authenticator error: Error while decoding CBOR from device.
```

From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] FIDO2 luks support
Date: Fri, 24 Apr 2020 11:30:15 +0000
Message-ID: <77826.c618956935@nixpkgs.nixlore.dev>
In-Reply-To: <77826@nixpkgs.nixlore.dev>
References: <77826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77826#issuecomment-618956935
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we could instead base this module on https://github.com/mjec/fido2-hmac-secret ?

It's actively used in Arch and based in the `libfido2` library that is maintained by Yubikey. I have a bit more faith in it working than an experimental rust `ctap` implementation that isn't too actively maintained

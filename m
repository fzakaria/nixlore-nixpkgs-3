From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-trezor broken by non-propagated mnemonic dependency
Date: Thu, 26 Oct 2017 16:48:42 +0000
Message-ID: <30831.c339728543@nixpkgs.nixlore.dev>
In-Reply-To: <30831@nixpkgs.nixlore.dev>
References: <30831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30831#issuecomment-339728543
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, the non-propagation of mnemonic/pkbdf2 also breaks trezor support in Electrum. Given that I'll rename the issue that trezor lib is in general broken for all users.

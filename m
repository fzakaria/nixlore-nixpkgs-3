From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 4 new audio derivations
Date: Tue, 22 Sep 2015 22:59:56 +0000
Message-ID: <10006.c142444684@nixpkgs.nixlore.dev>
In-Reply-To: <10006@nixpkgs.nixlore.dev>
References: <10006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10006#issuecomment-142444684
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Airwave needs vstsdk, and wineasio needs asiosdk. It won't be possible to install these automatically but it will be easier. vstsdk and asiosdk is proprietary but airwave and wineasio is not. Each of these  needs one header file from the sdk.

If not vstsdk, asiosdk is in, can I add airwave and wineasio anyway?

There is another derivation using requireFile (nixos.oraclejdk) the same way I did here.

From: "jensbin" <jensbin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Additional CA trust certificates to be used in other packages
Date: Fri, 16 Feb 2018 11:08:50 +0000
Message-ID: <34855.c366207398@nixpkgs.nixlore.dev>
In-Reply-To: <34855@nixpkgs.nixlore.dev>
References: <34855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34855#issuecomment-366207398
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the input @vcunat.

Hi @obadz, @a1russell, @FRidh
Would you agree to change the ```citrix_receiver``` package behavior to use the system truststore ```/etc/pki/tls/certs/ca-bundle.crt``` instead of ```${cacert}/etc/ssl/certs/ca-bundle.crt``` to respect additional added CA trusts?

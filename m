From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd ipv6 support broken in 19.03
Date: Wed, 27 Mar 2019 11:09:06 +0000
Message-ID: <56822.c477100588@nixpkgs.nixlore.dev>
In-Reply-To: <56822@nixpkgs.nixlore.dev>
References: <56822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56822#issuecomment-477100588
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I just tested this on 18.09 but it did not work either (the `ipv6` module was loaded by neither NixOS nor iproute2 and I got the `Operation not supported` error). Are you sure that you did not change anything else?

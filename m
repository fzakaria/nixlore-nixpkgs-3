From: "pirboazo" <pirboazo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn: update-resolve-conf.sh not found
Date: Fri, 22 Nov 2019 10:40:08 +0000
Message-ID: <73822.c557482778@nixpkgs.nixlore.dev>
In-Reply-To: <73822@nixpkgs.nixlore.dev>
References: <73822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73822#issuecomment-557482778
X-GitHub-Login: pirboazo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HI 
Thank you for the discussion. 
Finally I used the following expression:
`environment.etc.openvpn.source = "${pkgs.update-resolv-conf}/libexec/openvpn";`

I will make one last comment once I have gone through the major distributions.

redhat
debian 
arch

& guix ;-)

Have a good day to you.
Pierre

cc @abbradar

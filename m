From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect with updated wpa_supplicant
Date: Mon, 28 Sep 2015 12:40:31 +0000
Message-ID: <8332.c143731778@nixpkgs.nixlore.dev>
In-Reply-To: <8332@nixpkgs.nixlore.dev>
References: <8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8332#issuecomment-143731778
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i added this to my configuration, after installing `cacert` and downloading the root-certificate - without success

> security.pki.certificateFiles = [ "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt" /AddTrustExternalCARoot.crt];

i also updated networkmanager and wpa-supplicant, still nothing. then i tried my old `wpa_supplicant.conf`[1] without networkmanager and it still couldn't connect. [2]

@vcunat any other hints?

[1] http://pastebin.com/rAjpnKQT
[2] http://pastebin.com/Vs57D0z1

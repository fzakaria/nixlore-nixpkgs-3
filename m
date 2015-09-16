From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect with updated wpa_supplicant
Date: Wed, 16 Sep 2015 08:31:58 +0000
Message-ID: <8332.c140668965@nixpkgs.nixlore.dev>
In-Reply-To: <8332@nixpkgs.nixlore.dev>
References: <8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8332#issuecomment-140668965
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read that probably some fixes will be necessary soon on the infrastructure-side, as OSX10.11/iOS9 will use TLS-1.2 by default[1][2]. Could we make that fix (disabling TLS-1.2) a config option meanwhile? Or just wait, as the OSX release will happen in 2 weeks anyway?

Should i just annoy my Uni's IT-people until they change to a more recent/fixed version of RADIUS/whatever? Is there a better way? 

[1] https://community.aerohive.com/aerohive/topics/802-1x-compatibility-issue-with-freeradius-and-radiator-with-forthcoming-ios-9-and-os-x-el-capitan
[2] https://blog.winkelmeyer.com/2015/07/update-your-ssl-on-servers-to-support-tls-1-2-before-ios-9-and-os-x-10-11/

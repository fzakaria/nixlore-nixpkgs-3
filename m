From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM crashes with `nixos kernel: QQmlThread[2129]: segfault at 0 ip 00007fb27bef93ea sp 00007fb2622494b0 error 4 in libQt5Qml.so.5.9.1[7fb27bdec000+3e0000]`
Date: Sun, 26 Nov 2017 12:38:13 +0000
Message-ID: <32072.c347005740@nixpkgs.nixlore.dev>
In-Reply-To: <32072@nixpkgs.nixlore.dev>
References: <32072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32072#issuecomment-347005740
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you use a nixpkgs checkout? Or on which channel are you?

I thought that the bug should be fixed... Did you updated regularly or did that bug occur after an recent update?

Could you please enable sddm again and try the following:
`sudo rm -fr /var/lib/sddm/.cache/sddm-greeter/qmlcache`

From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Fri, 07 Sep 2018 23:48:54 +0000
Message-ID: <45030.c419594235@nixpkgs.nixlore.dev>
In-Reply-To: <45030@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#issuecomment-419594235
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/45030/commits/5cd9a35d5cfba8ec8efbef6989d22f49e04432d5 should allow those who are on `pkgs.linuxPackages_testing` to use nvidia, using NVIDIA Optimus as specified https://github.com/NixOS/nixpkgs/pull/42846 or bumblebee (though the assertion causes some problems) has been working for me.

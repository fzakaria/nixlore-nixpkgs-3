From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zim can't started: Failed running: /home/$username/zim
Date: Tue, 05 Jul 2016 06:40:33 +0000
Message-ID: <16716.c230398536@nixpkgs.nixlore.dev>
In-Reply-To: <16716@nixpkgs.nixlore.dev>
References: <16716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16716#issuecomment-230398536
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed (on NixOS 16.03, zim 0.63). A workaround, found after reading [1]: `(cd $(dirname $(command -v zim)) && ./zim)`

[1] https://bbs.archlinux.org/viewtopic.php?id=150810

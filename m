From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Change the default display manager
Date: Sun, 31 Jan 2016 02:36:10 +0000
Message-ID: <12516.c177363764@nixpkgs.nixlore.dev>
In-Reply-To: <12516@nixpkgs.nixlore.dev>
References: <12516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12516#issuecomment-177363764
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heydojo Slim is not compatible with [logind](http://www.freedesktop.org/wiki/Software/systemd/logind/).
More details can be found at [archlinux wiki](https://wiki.archlinux.org/index.php/SLiM):

> The SliM project has been abandoned (the project homepage is down, leaving a github mirror), and is not fully compatible with systemd, including logind sessions. Consider using a different Display manager or Xinitrc.

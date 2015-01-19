From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dovecot service doesn't start on reboot
Date: Mon, 19 Jan 2015 09:00:55 +0000
Message-ID: <5830.c70462786@nixpkgs.nixlore.dev>
In-Reply-To: <5830@nixpkgs.nixlore.dev>
References: <5830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5830#issuecomment-70462786
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman right, it's also up to the SW developer how to handle/wait for the network interfaces to bind as per `What does this mean for me, a Developer?` section from http://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/

however, in reality not every SW Dev follows these advices, that's why we wait for the `network.target` ;-)

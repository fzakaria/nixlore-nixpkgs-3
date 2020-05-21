From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Thu, 21 May 2020 13:46:52 +0000
Message-ID: <84232.c632095606@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-632095606
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest Quassel release does not build with Qt 5.14.x. There are patches for this, but they can not be easily backported. Appearantly the upstream Quassel maintainers have been very unresponsive since a long time, some of the main contributors are very frustrated about this and asked the maintainers if they could add someone to the team, but they refused. So it is uncertain when we will see a new release and I was thinking if we could just package the current master branch as "unstable-2020xxxx". There is also the possibility of a fork emerging from Quassel, in which case we would have to decide which version we package. What do you think about this @Phreedom @ttuegel ?

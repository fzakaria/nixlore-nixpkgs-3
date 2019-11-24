From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Sun, 24 Nov 2019 15:54:50 +0000
Message-ID: <73570.c557901504@nixpkgs.nixlore.dev>
In-Reply-To: <73570@nixpkgs.nixlore.dev>
References: <73570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570#issuecomment-557901504
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To explain more - yes yarn is expected to install bs platform to node_packages but it detects you already have binaries in system. Without this installed it would simply fail during yarn install. Usually people who really need this are either using [some workarounds](https://discourse.nixos.org/t/bs-platform-install/1520) or building projects within docker.

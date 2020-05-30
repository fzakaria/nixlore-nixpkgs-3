From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gazebo: remove
Date: Sat, 30 May 2020 16:40:55 +0000
Message-ID: <88466.c636355391@nixpkgs.nixlore.dev>
In-Reply-To: <88466@nixpkgs.nixlore.dev>
References: <88466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88466#issuecomment-636355391
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To summarize: `sdformat`, `gazebo` and `ignition-transport` have been broken (either silently or marked) since 2016. This PR removes them and `ignition-math`, which is only used in `gazebo`. Additionally, their maintainer @therealpxc has asked to be removed, which orphans `genromfs` and `qgroundcontrol`.

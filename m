From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: automatically use user namespaces on supporting systems
Date: Tue, 08 Jan 2019 13:34:07 +0000
Message-ID: <28425.c452299724@nixpkgs.nixlore.dev>
In-Reply-To: <28425@nixpkgs.nixlore.dev>
References: <28425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28425#issuecomment-452299724
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asbachb I'd say an option would be better to allow users to manage that them-self.
Also given that [lxcfs](https://linuxcontainers.org/lxcfs/introduction/) is still a things makes me wonder if systemd still needs it for some cgroup actions or if everything can be covered by cgroup namespaces these days.

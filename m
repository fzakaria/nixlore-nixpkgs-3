From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] docker, dockerTools: Unpin Go 1.9 (remove Go from Docker closure)
Date: Mon, 04 Jun 2018 02:59:19 +0000
Message-ID: <41435.c394221812@nixpkgs.nixlore.dev>
In-Reply-To: <41435@nixpkgs.nixlore.dev>
References: <41435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41435#issuecomment-394221812
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `docker_18_05` should be built with Go 1.10, but `docker_18_03` — with Go 1.9.
https://github.com/docker/docker-ce/blob/v18.03.1-ce/components/engine/Dockerfile.e2e#L2
https://github.com/docker/docker-ce/blob/v18.05.0-ce/components/engine/Dockerfile.e2e#L2
/cc @srhb

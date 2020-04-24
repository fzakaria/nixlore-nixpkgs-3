From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Fri, 24 Apr 2020 18:49:34 +0000
Message-ID: <85933.c619184132@nixpkgs.nixlore.dev>
In-Reply-To: <85933@nixpkgs.nixlore.dev>
References: <85933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933#issuecomment-619184132
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would this allow us to switch to using `cgroupsv2` in `systemd` by default? My understanding was that docker was holding us back for that change. Some previous discussion here: https://github.com/NixOS/nixpkgs/issues/73800 https://github.com/NixOS/nixpkgs/pull/68096

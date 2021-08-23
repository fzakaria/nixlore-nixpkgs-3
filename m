From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage: schema upgrade
Date: Mon, 23 Aug 2021 12:58:55 +0000
Message-ID: <75275.c903741544@nixpkgs.nixlore.dev>
In-Reply-To: <75275@nixpkgs.nixlore.dev>
References: <75275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75275#issuecomment-903741544
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I presume that is wrong right there. The entrypoint is not a list:
https://pkg.go.dev/github.com/containers/podman/v2/libpod#ContainerImageConfig

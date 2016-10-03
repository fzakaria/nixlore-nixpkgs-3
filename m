From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools: add docs to docker build functions
Date: Mon, 03 Oct 2016 20:44:32 +0000
Message-ID: <19024.c251221283@nixpkgs.nixlore.dev>
In-Reply-To: <19024@nixpkgs.nixlore.dev>
References: <19024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19024#issuecomment-251221283
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As to the pullImage function, it seems to be broken; either the API has changed or we're using it wrong.

We might have some updating to do:
- https://github.com/docker/docker/blob/master/image/spec/v1.2.md
- https://docs.docker.com/registry/spec/api/ (at present, the V2 registry spec)
- https://github.com/docker/docker/pull/11271 (Push and pull to v2 registries with sha256 instead of tarsum)

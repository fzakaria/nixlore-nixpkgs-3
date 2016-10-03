From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools: add docs to docker build functions
Date: Mon, 03 Oct 2016 21:03:14 +0000
Message-ID: <19024.c251226309@nixpkgs.nixlore.dev>
In-Reply-To: <19024@nixpkgs.nixlore.dev>
References: <19024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19024#issuecomment-251226309
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I just found that there's what looks to be a pretty full-featured python library for docker; probably if we used this library instead of curls we'd be able to get the functionality in a cleaner way

If you're referring to https://github.com/docker/docker-py, I think that only provides a client for communicating with the docker daemon, and not connecting to the registry directly: https://docker-py.readthedocs.io/en/latest/api/

> @cstrahan are you suggesting modifying how we build the layers themselves? That might be a great idea but seeing as the current stuff seems to work OK (not that I've used it a whole ton yet), it might not be necessary at this point.

Not for now, but maybe later.

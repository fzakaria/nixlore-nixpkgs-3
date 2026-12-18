From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: disallow LLMs for translations of prose
Date: Fri, 18 Dec 2026 17:03:11 +0000
Message-ID: <599954.rc4980635300@nixpkgs.nixlore.dev>
In-Reply-To: <599954.rc4872949241@nixpkgs.nixlore.dev>
References: <599954@nixpkgs.nixlore.dev> <599954.rc4872949241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599954#discussion_r4980635300
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md

@7c6f434c ...if you like, here's one more parallel: when you take a picture with a modern smartphone, it will often use auto-exposure and auto-focus, automatically run some color-mapping, possibly stitch and mix multiple consecutive images into a pretty HDR image, and nowadays even run a prettifying network that will inpaint craters on the moon. This is all swell, but say one is trying to compose those images into a bigger 3D scene, more complete and consistent, amenable to re-lighting and to placing virtual objects? Trying to re-compute the HDR or panorama with an additional raw photograph or with corrected alignment?

All of those "photographs" having been generated from diverse and unknown lens and post-processing parameters, and already being artistic mixtures of multiple actual sensor measurements, we find ourselves going lengths to model all of these filters and pipelines in order to reverse them, before we can run our own pipelines. When we collect the `.raw` images in the first place, it is trivial to produce our own HDR, and to try out multiple different pipelines. To interpret the sensor data through multiple different "lenses"

P.S. Funny, this just floated up in my timeline https://mastodon.social/@funkvolk/117798223105027591

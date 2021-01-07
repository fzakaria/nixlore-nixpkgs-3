From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage: schema upgrade
Date: Thu, 07 Jan 2021 11:52:31 +0000
Message-ID: <75275.c756070544@nixpkgs.nixlore.dev>
In-Reply-To: <75275@nixpkgs.nixlore.dev>
References: <75275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75275#issuecomment-756070544
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google Container Registry started giving me `received unexpected HTTP status: 500 Internal Server Error`s when pushing images built using `dockerTools`.
I'm not entirely sure that it's caused by the old schema, but it seems rather likely.

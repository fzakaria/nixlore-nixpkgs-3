From: "PinguDEV-original" <PinguDEV-original@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 3.4.3 -> 4.0.0
Date: Sat, 26 Dec 2026 21:38:42 +0000
Message-ID: <603364.c8103893402@nixpkgs.nixlore.dev>
In-Reply-To: <603364@nixpkgs.nixlore.dev>
References: <603364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603364#issuecomment-8103893402
X-GitHub-Login: PinguDEV-original
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Like with Immich 3, I don't think this should be backported, but we will see if the v4 mobile app will break with the v3 server.
> 
> According to the migration guide "a v4 mobile app only supports Immich servers on v3 or v4." ([link](https://immich.app/blog/v4-migration#mobile)) so it should not be a problem.

I am not sure about security patches for the server though, maybe they only publish security updates for v4, not v3? If so I think it would be better to backport it (ig?).

From: "izuk" <izuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: remove dependence on buildFHSUserEnv
Date: Tue, 28 Feb 2017 00:07:40 +0000
Message-ID: <23074.c282898958@nixpkgs.nixlore.dev>
In-Reply-To: <23074@nixpkgs.nixlore.dev>
References: <23074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23074#issuecomment-282898958
X-GitHub-Login: izuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be nicer to change the patch to replace /bin/bash with @bash@/bin/bash and then run one of the substitute* scripts in postPatch.  I think that would also require propagatedBuildInputs.  Not sure.

I can look at that later this week if anyone thinks that's a good idea.

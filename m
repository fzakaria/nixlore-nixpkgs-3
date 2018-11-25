From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: remove cross suffix from envHook
Date: Sun, 25 Nov 2018 01:57:31 +0000
Message-ID: <50881.c441409271@nixpkgs.nixlore.dev>
In-Reply-To: <50881@nixpkgs.nixlore.dev>
References: <50881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50881#issuecomment-441409271
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 the modernized equivalences don't actually exist, as I didn't want to create two ways to do the same thing / start a renaming battle right off the bat. But they would be, respectively, `depsBuildHostPropagated` and `depsHostTargetPropagated`. (That `Propagated` suffix naming scheme is used for all the `deps*` I did actually create.)

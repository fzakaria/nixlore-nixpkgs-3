From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenvs: Distinguish between `extraBuildInputs` and `extraNativeBuildInputs`
Date: Tue, 15 Aug 2017 22:43:21 +0000
Message-ID: <28304.c322609563@nixpkgs.nixlore.dev>
In-Reply-To: <28304@nixpkgs.nixlore.dev>
References: <28304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28304#issuecomment-322609563
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah so the underlying issue is `bootstrap-tools/bin` gets on the PATH. IMO that's a pretty coarse-grained PATH entry, but fixing it out of scope.

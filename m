From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of `selfNativeBuildInput`
Date: Thu, 19 Oct 2017 17:34:36 +0000
Message-ID: <30587.c337981002@nixpkgs.nixlore.dev>
In-Reply-To: <30587@nixpkgs.nixlore.dev>
References: <30587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30587#issuecomment-337981002
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging @Ericson2314. What is the status of this attribute? Should it be used? What purpose does it serve? It seems to me like it would be simpler if we just explicitly added `buildPackages.guile` to `nativeBuildInputs`.

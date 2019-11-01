From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth-editor: use qt's mkDerivation
Date: Fri, 01 Nov 2019 18:59:49 +0000
Message-ID: <72465.c548911435@nixpkgs.nixlore.dev>
In-Reply-To: <72465@nixpkgs.nixlore.dev>
References: <72465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72465#issuecomment-548911435
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was the content of the wrapper without using wrapQtApp

Yeah, `.vsedit-wrapped` actually was another wrapper script that called `..vsedit-wrapped-wrapped`.
> LGTM +1 I can perform the backport manually for you as well.

Thanks!

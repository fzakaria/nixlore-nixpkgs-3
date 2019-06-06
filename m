From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: fix + add multinomials 1.3 + coqeal 1.0.0
Date: Thu, 06 Jun 2019 08:37:39 +0000
Message-ID: <62718.c499403198@nixpkgs.nixlore.dev>
In-Reply-To: <62718@nixpkgs.nixlore.dev>
References: <62718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62718#issuecomment-499403198
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About naming, something looks wrong: it is OK to have different versions of a library for different versions of Coq. But for a given version of Coq, one version of the library should be enough. Otherwise you are bound to have to deal with an exponential mess.

It's not enough, some libraries are compatible only with a restricted set of versions of the others...

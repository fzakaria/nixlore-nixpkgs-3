From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R and OpenBLAS not buildable on MacOS X
Date: Thu, 05 Nov 2015 11:35:40 +0000
Message-ID: <10834.c154037182@nixpkgs.nixlore.dev>
In-Reply-To: <10834@nixpkgs.nixlore.dev>
References: <10834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10834#issuecomment-154037182
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite follow. You're saying there is an error in OpenBLAS that breaks the build on Darwin. But you also seem to say that this error is not present any more in the version of OpenBLAS shipped by Nixpkgs. Don't these two statement contradict each other?

Anyway, work on fixing R for Darwin is well underway in https://github.com/NixOS/nixpkgs/pull/10623.

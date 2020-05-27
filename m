From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell needs more documentation in the manual
Date: Wed, 27 May 2020 11:10:58 +0000
Message-ID: <58624.c634591136@nixpkgs.nixlore.dev>
In-Reply-To: <58624@nixpkgs.nixlore.dev>
References: <58624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58624#issuecomment-634591136
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason to ever use non-native buildInputs, since the derivation is never built and thus there is no build target, but instead the inputs should be working on the 'builder' that invokes the shell?

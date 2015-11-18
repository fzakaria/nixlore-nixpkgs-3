From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable channel hasn't updated for 14+ days
Date: Wed, 18 Nov 2015 23:52:35 +0000
Message-ID: <11097.c157901900@nixpkgs.nixlore.dev>
In-Reply-To: <11097@nixpkgs.nixlore.dev>
References: <11097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11097#issuecomment-157901900
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For kgamma, check for a patch upstream. CMake doesn't keep backwards compatibility between versions, so you can't just upgrade it globally. You will need an upstream patch for kgamma to fix it properly. If there is no upstream patch, I guess your options are to use an older CMake for kgamma or drop kgamma as unmaintained upstream.

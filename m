From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rubyLibs.bundler broken - don't know how to set dontPatchShebangs = 1;
Date: Wed, 14 May 2014 20:51:06 +0000
Message-ID: <1804.c43135791@nixpkgs.nixlore.dev>
In-Reply-To: <1804@nixpkgs.nixlore.dev>
References: <1804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1804#issuecomment-43135791
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should fix this by fixing the patchShebangs function. See comments in https://github.com/NixOS/nixpkgs/issues/2146.

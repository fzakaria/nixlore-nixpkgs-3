From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox lacks /share/applications/
Date: Mon, 14 Dec 2015 11:38:56 +0000
Message-ID: <11588.c164416364@nixpkgs.nixlore.dev>
In-Reply-To: <11588@nixpkgs.nixlore.dev>
References: <11588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11588#issuecomment-164416364
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chromium solved this issue by hiding the true base chromium package in a let block, then exposing the wrapper to nixpkgs, so your always using the wrapped version

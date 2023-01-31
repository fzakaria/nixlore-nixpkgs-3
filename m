From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation without an "out" output not possible
Date: Tue, 31 Jan 2023 14:08:26 +0000
Message-ID: <16182.c1410418794@nixpkgs.nixlore.dev>
In-Reply-To: <16182@nixpkgs.nixlore.dev>
References: <16182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16182#issuecomment-1410418794
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is now more feasible to make a derivation without `out`. You can use the improved error message to guide which outputs to declare, but there's more work to be done.

Indeed the linked commit does not close the issue.

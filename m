From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Darwin stdenv to work on Sierra
Date: Wed, 12 Oct 2016 16:36:21 +0000
Message-ID: <19470.c253266695@nixpkgs.nixlore.dev>
In-Reply-To: <19470@nixpkgs.nixlore.dev>
References: <19470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19470#issuecomment-253266695
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So on my Sierra box, I'm not starting from scratch, I'm using binary packages that I built on my El Cap box from a34ec1517fc76dca1d3aa1cd3f04a04ef4109753. (That environment mostly works on Sierra for things like Emacs, `gpg`, etc.; I just can't get very far when trying to build source because of the `libiconv` and `clock_gettime`, etc. issues.)

Could that have anything to do with why this is not building for me but works for you? Should I be starting from a blank template?

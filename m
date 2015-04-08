From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building gfortran fails on darwin
Date: Wed, 08 Apr 2015 20:32:44 +0000
Message-ID: <7261.c91028784@nixpkgs.nixlore.dev>
In-Reply-To: <7261@nixpkgs.nixlore.dev>
References: <7261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7261#issuecomment-91028784
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known issue. It's been resolved in the [pure-darwin](https://github.com/copumpkin/nixpkgs) branch, but I don't remember how tightly coupled the fix is to the rest of the changes in that branch. @copumpkin?

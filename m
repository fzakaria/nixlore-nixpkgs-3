From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: help2man seems to be broken
Date: Wed, 28 Jan 2015 11:17:03 +0000
Message-ID: <5988.c71817851@nixpkgs.nixlore.dev>
In-Reply-To: <5988@nixpkgs.nixlore.dev>
References: <5988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5988#issuecomment-71817851
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error `help2man: can't get`--help' info from ./bladeRF-cli` doesn't look like an error in help2man to me. It rather looks like a bug in the build system of libbladeRF. But I have just glanced at it and its hard to build locally, as your branch for PR #5962 has disappeared.

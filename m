From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltrace: fix warnings and bugs using patches from debian
Date: Wed, 02 May 2018 19:03:44 +0000
Message-ID: <39877.c386086124@nixpkgs.nixlore.dev>
In-Reply-To: <39877@nixpkgs.nixlore.dev>
References: <39877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39877#issuecomment-386086124
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the curious, looks like aarch64 build already failed.

As future work someone might want to look through ubuntu's patches[1] which apparently fix on aarch64 and some other things.

[1] https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/trusty/ltrace/trusty/files/head:/debian/patches/

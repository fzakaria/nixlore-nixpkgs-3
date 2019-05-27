From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-make: 0.19.1 -> 0.19.2
Date: Mon, 27 May 2019 02:38:26 +0000
Message-ID: <62077.c496058918@nixpkgs.nixlore.dev>
In-Reply-To: <62077@nixpkgs.nixlore.dev>
References: <62077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62077#issuecomment-496058918
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut Thanks for the review, but fyi, ofBorg didn't actually do any builds here, it only did evaluation checks. ofBorg builds get done when either a trusted user makes a PR, or a trusted user issues a command like this (see https://github.com/NixOS/ofborg for more info):

@GrahamcOfBorg build cargo-make

(In the checks you can see "cargo-make on x86_64-linux" and "cargo-make on x86_64-darwin" now)

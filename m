From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Mon, 09 Sep 2013 16:15:55 +0000
Message-ID: <792.c24090859@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-24090859
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe "short-lived" was badly worded. What I mean is that myEnvFun is for setting up a environments with a limited scope, similar to how you can have local variables in a sub-routine. The nix profiles on the other hand, are for setting up more "global" environments.

Use of myEnvFun is a supplement, not a replacement, for the nix profiles.

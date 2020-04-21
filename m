From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab:12.8.8 -> 12.8.9
Date: Tue, 21 Apr 2020 20:34:01 +0000
Message-ID: <85623.c617399706@nixpkgs.nixlore.dev>
In-Reply-To: <85623@nixpkgs.nixlore.dev>
References: <85623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85623#issuecomment-617399706
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manveru thanks for taking a look!

I didn't run into the `vgo2nix` error, and applied your suggestion as a commit in the (now updated) PR.

I successfully managed to build gitlab with it, ~~currently running the tests~~ the tests succeeded! :tada: 

Is there a bug report open about `bundix -l` misinterpreting the warning as an error?

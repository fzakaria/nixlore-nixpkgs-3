From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove hostname checking to allow more options than are built in.
Date: Wed, 01 Jan 2014 14:31:37 +0000
Message-ID: <1417.c31423720@nixpkgs.nixlore.dev>
In-Reply-To: <1417@nixpkgs.nixlore.dev>
References: <1417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1417#issuecomment-31423720
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whats the right way to use local patches like this without polluting my local nixpkgs copy. Can it be done from configuration.nix as a function on the nixpkgs repo? Or is there a better way?

Perhaps related. With multiple branches of features that I want to be able to use before/during the PR process, do you keep a merge branch, cherry pick or push individual commits?

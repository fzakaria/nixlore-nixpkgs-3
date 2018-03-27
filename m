From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove placeholder usage
Date: Tue, 27 Mar 2018 15:22:52 +0000
Message-ID: <37860.c376566040@nixpkgs.nixlore.dev>
In-Reply-To: <37860@nixpkgs.nixlore.dev>
References: <37860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37860#issuecomment-376566040
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO we should just merge this immediately and test it through Hydra. The ```placeholder``` usage means that evaluation is broken for Nix 1.11 users which is pretty critical (and means they can't upgrade even if they want to).

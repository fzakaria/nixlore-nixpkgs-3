From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: add a test for config.users.mutableUsers.
Date: Sun, 19 Nov 2017 20:39:52 +0000
Message-ID: <31569.c345547752@nixpkgs.nixlore.dev>
In-Reply-To: <31569@nixpkgs.nixlore.dev>
References: <31569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31569#issuecomment-345547752
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When seeing why the tests fail, make sure to be rebased on a recent master. That is how the tests are run, and sometimes this is caused by breakage already on master.

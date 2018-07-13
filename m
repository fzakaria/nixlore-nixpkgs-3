From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "bazel: fix darwin build on hydra"
Date: Fri, 13 Jul 2018 13:50:41 +0000
Message-ID: <43479.c404839408@nixpkgs.nixlore.dev>
In-Reply-To: <43479@nixpkgs.nixlore.dev>
References: <43479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43479#issuecomment-404839408
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry but there have been no PRs for alternatives yet. Bazel is a pretty important build tool and should run on macOS! Why it doesn’t is probably bazel’s fault and not Nixpkgs so I guess we should try to fix this there.

I had a branch that was a little cleaner but it never worked properly. By design bazel goes out of its way to ignore the user’s settings so some sort of hack is almost certainly needed (but i agree that it could definitely be made better than it was). But no one has done the work to do that yet.

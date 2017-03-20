From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx recommends mainline as default branch
Date: Mon, 20 Mar 2017 18:52:54 +0000
Message-ID: <21665.c287861477@nixpkgs.nixlore.dev>
In-Reply-To: <21665@nixpkgs.nixlore.dev>
References: <21665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21665#issuecomment-287861477
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To summarize:

 * On release branches, we update only to minor `nginxStable` versions (like 1.10.x, not 1.10 -> 1.12) but major `nginxMainline` versions (like 1.11 -> 1.13)
 * On the master branch, we update `nginxStable` & `nginxMainline` normally with breaking changes

Documentation update is coming up.

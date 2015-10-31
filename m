From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: revived clang patch
Date: Sat, 31 Oct 2015 00:08:31 +0000
Message-ID: <10622.c152676889@nixpkgs.nixlore.dev>
In-Reply-To: <10622@nixpkgs.nixlore.dev>
References: <10622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10622#issuecomment-152676889
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pikajude 
The patch is deleted in staging branch after it was introduced to master. If the staging branch is merged into the master, the patch will be deleted, results in build failure on Darwin. This pull request revives the patch in staging branch. Why does 0a32eab91e7a547325958da2581933a98095d50c delete the patch? I could not build the package on OS X 10.11 on the staging branch nor on the master branch merged with the staging branch.

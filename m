From: "desiderius" <desiderius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages: update translationstring 1.1 to 1.3
Date: Thu, 09 Apr 2015 07:10:37 +0000
Message-ID: <7241.c91132836@nixpkgs.nixlore.dev>
In-Reply-To: <7241@nixpkgs.nixlore.dev>
References: <7241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7241#issuecomment-91132836
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, another build failure but this thime I cannot see why (the log reached the 4 Mb limits). Is there a way to improve my workflow before submitting PR for python modules (I just began my journey with NixOS) ?

Currently I uses a set of .nix files (one for each python version) with the module that I want to update. Then I uses nix-shell for testing. Obviously, in this manner, I only checks that the updated module can be correctly build...

From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: use leaveDotGit as input for the hash, i.e. rebuild if it changes
Date: Sat, 23 Jul 2016 15:20:35 +0000
Message-ID: <6700.c234723678@nixpkgs.nixlore.dev>
In-Reply-To: <6700@nixpkgs.nixlore.dev>
References: <6700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6700#issuecomment-234723678
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is you're telling nix exactly what to expect and sees it already has it. I think there is a usability issue around this problem in a greater sense.

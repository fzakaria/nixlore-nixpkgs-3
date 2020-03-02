From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab: gitaly throws warnings at the user
Date: Mon, 02 Mar 2020 16:36:31 +0000
Message-ID: <79374.c593493883@nixpkgs.nixlore.dev>
In-Reply-To: <79374@nixpkgs.nixlore.dev>
References: <79374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79374#issuecomment-593493883
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for replying so late to this - I tried investigating this [a while ago](https://github.com/NixOS/nixpkgs/pull/77645#issuecomment-575194433), but it still puzzles me. I get why it reports it and printing the variable which tracks required paths shows that both paths, the symlink and the real path, are indeed loaded, but why? The good news is that this seems totally benign, just irritating...

From: "johnchildren" <johnchildren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using postgis & postgresql inside a nix-shell
Date: Wed, 04 Apr 2018 07:58:28 +0000
Message-ID: <38369.c378514398@nixpkgs.nixlore.dev>
In-Reply-To: <38369@nixpkgs.nixlore.dev>
References: <38369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38369#issuecomment-378514398
X-GitHub-Login: johnchildren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, weird, well you shouldn't need all of those utilities at least, I just exposed them because I was using them to create databases in my shell. I had been using this with other extensions than postgis so there might have been a mismatch there? But it had seemed to work before with it available.

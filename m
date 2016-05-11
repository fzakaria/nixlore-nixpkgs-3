From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python: autogenerate PyPI source data (2)
Date: Wed, 11 May 2016 13:52:48 +0000
Message-ID: <15007.c218465701@nixpkgs.nixlore.dev>
In-Reply-To: <15007@nixpkgs.nixlore.dev>
References: <15007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15007#issuecomment-218465701
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GitHub

you're crazy :)

Alright, I'll try to do the same with rubygems since I'm more fluent in ruby. I will start by exporting everything and see how much data it would amount to. Having all the versions is going to be the most useful for users who use nix in their projects since most projects lag a bit behind in terms of dependency versions. And then we can also avoid the talks where we need N versions of a package because of version boundaries. Also, maybe gzipping the json file could be enough.

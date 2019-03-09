From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers: reload fails with user namespace enabled
Date: Sat, 09 Mar 2019 21:17:01 +0000
Message-ID: <57087.c471222699@nixpkgs.nixlore.dev>
In-Reply-To: <57087@nixpkgs.nixlore.dev>
References: <57087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57087#issuecomment-471222699
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's my use case exactly -- fully declarative containers, so read-only store should be enough.

I checked the module you linked and it looks pretty good, are you planning to create a PR to push it upstream at some point? :) As far as I can tell, it's much easier to customize it (e.g. add or remove bind mounts and change other parameters of nspawn) than in the current containers module.

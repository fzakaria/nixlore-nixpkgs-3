From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.21.1 -> 0.22.0
Date: Sat, 11 Aug 2018 13:49:03 +0000
Message-ID: <44882.c412276287@nixpkgs.nixlore.dev>
In-Reply-To: <44882@nixpkgs.nixlore.dev>
References: <44882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44882#issuecomment-412276287
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I would appreciate if you make the change once you find the time :)

Now that I think about it that for loop should be unnecessary anyways, `patchShebangs 'util'` should work just as well. Please also add an explanation comment to the patch ("Patch hard-coded paths in the makefile"). If you want to go the extra mile, it would be best to contact upstream and ask them about configurability. But that's not a hard requirement for me to merge this.

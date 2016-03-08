From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-new: build of trivial packageset fails
Date: Tue, 08 Mar 2016 16:49:15 +0000
Message-ID: <13764.c193859702@nixpkgs.nixlore.dev>
In-Reply-To: <13764@nixpkgs.nixlore.dev>
References: <13764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13764#issuecomment-193859702
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure that’s how it should work? I used exactly the same statement around half a year ago and it worked fine.

Especially those two lines weren’t there the last time I checked:

```
/nix/store/xqlf0dmmzi79mhn7b51shmfqw6lq59y3-stdenv/setup: line 849: cd: ./share/texmf/web2c/: No such file or directory
builder for ‘/nix/store/q7jhlcqn9cmbdqjkgnax67qk1qwxd2hf-texlive-combined-2015.drv’ failed with exit code 
```

From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] simple-mtpfs: init at 0.2
Date: Wed, 13 Jan 2016 13:57:35 +0000
Message-ID: <11967.c171297869@nixpkgs.nixlore.dev>
In-Reply-To: <11967@nixpkgs.nixlore.dev>
References: <11967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11967#issuecomment-171297869
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't pass the install phase:

```
install flags: install    
make: *** No rule to make target 'install'.  Stop.
```

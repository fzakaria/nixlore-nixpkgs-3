From: "OlivierNicole" <OlivierNicole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to properly setup a shared (home) printer?
Date: Mon, 05 Jun 2017 15:51:32 +0000
Message-ID: <13901.c306224847@nixpkgs.nixlore.dev>
In-Reply-To: <13901@nixpkgs.nixlore.dev>
References: <13901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13901#issuecomment-306224847
X-GitHub-Login: OlivierNicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for me, I just had to do 1-2-3, except I added the following option:
```
services.avahi.nssmdns
```
And it worked.

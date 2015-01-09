From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils fails to build with assertion failures in check phase
Date: Fri, 09 Jan 2015 04:00:19 +0000
Message-ID: <5652.c69290366@nixpkgs.nixlore.dev>
In-Reply-To: <5652@nixpkgs.nixlore.dev>
References: <5652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5652#issuecomment-69290366
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically, all the assertion failures seem to be of the form:
```
test-utimens.h:39: assertion '0 <= utimecmp (BASE "file", &st2, &st1, UTIMECMP_TRUNCATE_SOURCE)' failed
```

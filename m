From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch-bower: 0.10 -> 0.11
Date: Tue, 20 Aug 2019 07:30:27 +0000
Message-ID: <66971.c522891644@nixpkgs.nixlore.dev>
In-Reply-To: <66971@nixpkgs.nixlore.dev>
References: <66971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66971#issuecomment-522891644
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to run ``bower`` it doesn't find notmuch:

```
# ./bower 
/bin/sh: line 0: exec: notmuch: not found
Errors in configuration file:
process returned with exit code 127
could not derive default from_address from .notmuch-config
```

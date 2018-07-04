From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 52.8.0 -> 52.9.0 [Critical security fixes]
Date: Wed, 04 Jul 2018 15:45:01 +0000
Message-ID: <43012.c402513503@nixpkgs.nixlore.dev>
In-Reply-To: <43012@nixpkgs.nixlore.dev>
References: <43012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43012#issuecomment-402513503
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be merged as is, but it would be useful if you could introduce a variable with the version, such that size of the diff for the next time this changes is cut in about half.

I.e.
```
let thunderbird_version = "52.9.0"; in 
<rest of code>
```(The version should be specified at most once in the whole file.)

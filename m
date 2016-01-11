From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Mon, 11 Jan 2016 14:47:40 +0000
Message-ID: <6390.c170575230@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-170575230
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nrolland @jmatsushita I am still running into this same error:

```
Linking dist/build/site/site ...
ld: framework not found Cocoa
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
```

Did you ever solve it in your case?

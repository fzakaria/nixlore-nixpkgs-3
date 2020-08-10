From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm8-19.2.1 buildfix
Date: Mon, 10 Aug 2020 08:56:04 +0000
Message-ID: <87958.c671238590@nixpkgs.nixlore.dev>
In-Reply-To: <87958@nixpkgs.nixlore.dev>
References: <87958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87958#issuecomment-671238590
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ludovicc I'm curious to see what @grahamc does. This would be the jvmci which is failling for you, that's a relief imo. Why it's failing is hard to say, but I'm not sure this will work sandboxed on darwin, since it's using /Libraries/Java modules built into the macos system. I'm not a osx expert, but I have one and will test again soon.

From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collisions with (python?) buildEnv
Date: Thu, 26 Nov 2015 13:46:10 +0000
Message-ID: <11261.c159919348@nixpkgs.nixlore.dev>
In-Reply-To: <11261@nixpkgs.nixlore.dev>
References: <11261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11261#issuecomment-159919348
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vnucat Yeah, it did produce something in the end, but it did not bring any further comprehension (it looks a bit like rainbow spaghetti).

It is not clear to me what the --tree format actually outputs, so the original question still stands: why is there a dependency on requests-1.2.3? 

When I replaced the python35 everywhere with python27, it still had the exact same conflict.

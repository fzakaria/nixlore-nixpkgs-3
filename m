From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: shellHook, globally override prefix, so development of other packages is possible
Date: Wed, 12 Mar 2014 21:19:57 +0000
Message-ID: <1934.c37466927@nixpkgs.nixlore.dev>
In-Reply-To: <1934@nixpkgs.nixlore.dev>
References: <1934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1934#issuecomment-37466927
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay this does not look so good, because now different distutils-cfg for every pacage is built and i don't belive this is wanted. Can you merge only the first file(distutils-cfg overideCfg)

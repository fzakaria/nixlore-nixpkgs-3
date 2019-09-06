From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: No longer use vendored dependencies
Date: Fri, 06 Sep 2019 07:15:18 +0000
Message-ID: <68189.c528741233@nixpkgs.nixlore.dev>
In-Reply-To: <68189@nixpkgs.nixlore.dev>
References: <68189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68189#issuecomment-528741233
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the wtf project renamed the binary from `wtf` to `wtfutil`. I could not easily see how I can change the binary too, short of just renaming it in the postBuild.

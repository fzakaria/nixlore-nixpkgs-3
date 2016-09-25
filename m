From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: break into own package
Date: Sun, 25 Sep 2016 21:46:55 +0000
Message-ID: <18935.c249448726@nixpkgs.nixlore.dev>
In-Reply-To: <18935@nixpkgs.nixlore.dev>
References: <18935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18935#issuecomment-249448726
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't have a strong opinion on where the actual expression should be. Just found it a bit odd that I had to reach the package through `pythonPackages` when it on the surface didn't seem at all related to Python.

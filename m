From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container with privateNetwork fails to start if name is too long
Date: Sat, 10 Apr 2021 21:59:02 +0000
Message-ID: <38509.c817207834@nixpkgs.nixlore.dev>
In-Reply-To: <38509@nixpkgs.nixlore.dev>
References: <38509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-817207834
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the check is also valid and useful thing, so I don't know what would be good...but yes that's probably the simplest solution. I currenty worked around it with disabledImports and a patched file.

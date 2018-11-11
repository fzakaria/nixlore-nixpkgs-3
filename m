From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: use of meta.tests causes evaluation errors
Date: Sun, 11 Nov 2018 14:23:44 +0000
Message-ID: <50230.c437674370@nixpkgs.nixlore.dev>
In-Reply-To: <50230@nixpkgs.nixlore.dev>
References: <50230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50230#issuecomment-437674370
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking this in `nix` itself seems out of place to me, but using patthru is  probably the best quick fix.

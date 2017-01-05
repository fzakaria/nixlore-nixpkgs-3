From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: allow gtk-free builds
Date: Thu, 05 Jan 2017 23:02:05 +0000
Message-ID: <21658.c270783327@nixpkgs.nixlore.dev>
In-Reply-To: <21658@nixpkgs.nixlore.dev>
References: <21658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21658#issuecomment-270783327
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put the `withMug` flag back, but default it to `stdenv.isLinux`. Hopefully that does the right thing for most people.

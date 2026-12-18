From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: Fix Zsh completions and generate native completions for SDK 10+
Date: Fri, 18 Dec 2026 17:05:59 +0000
Message-ID: <596042.c7847594633@nixpkgs.nixlore.dev>
In-Reply-To: <596042@nixpkgs.nixlore.dev>
References: <596042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596042#issuecomment-7847594633
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218170559.qOgqPGToxVfo9rTKBgwVrE6Jg042OnKoyUKboIF62pI@z>

> Hey, I've identified this as breaking my pkgs.libation build on aarch64-linux:

What makes you suspect this change?  Your build failure is from 10.0.15, but I think this was merged when we had 10.0.14.  I wonder if it's the same thing as #603842

Edit: I was wrong about the versions.  10.0.15 was when it was merged.

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03]: python38Packages.uvloop: enable build
Date: Sat, 04 Apr 2020 16:22:07 +0000
Message-ID: <84224.c609052760@nixpkgs.nixlore.dev>
In-Reply-To: <84224@nixpkgs.nixlore.dev>
References: <84224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84224#issuecomment-609052760
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh yea, i didnt backport that because it could be a breaking change in a few cases.

This only really comes into play if there's compiled code.

Feel free to alter the commit so that it works on 20.03. No use in adding something that is unable to build.

Thanks for doing this!

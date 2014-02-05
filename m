From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generate /etc/passwd and /etc/group statically
Date: Wed, 05 Feb 2014 14:49:19 +0000
Message-ID: <1076.c34181756@nixpkgs.nixlore.dev>
In-Reply-To: <1076@nixpkgs.nixlore.dev>
References: <1076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1076#issuecomment-34181756
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is ugly. But I wanted to make it non-trivial to miss the priority between `hashedPassword`, `password` and `passwordFile`. As I've mentioned earlier, it would be much nicer to have the type system make it clear, than the description.

I'll merge this now.

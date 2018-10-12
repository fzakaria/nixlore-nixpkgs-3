From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 loses contents of "default" profile
Date: Fri, 12 Oct 2018 15:09:03 +0000
Message-ID: <48255.c429358765@nixpkgs.nixlore.dev>
In-Reply-To: <48255@nixpkgs.nixlore.dev>
References: <48255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48255#issuecomment-429358765
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see how #45784 could have broken something in such a non-deterministic way that reboots would help. That would be truly mysterious.

But assuming it did, does reverting it help in a deterministic way?

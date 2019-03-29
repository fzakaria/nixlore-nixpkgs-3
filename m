From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inter-ui: 3.1 -> 3.3
Date: Fri, 29 Mar 2019 05:36:05 +0000
Message-ID: <57605.c477874093@nixpkgs.nixlore.dev>
In-Reply-To: <57605@nixpkgs.nixlore.dev>
References: <57605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57605#issuecomment-477874093
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think fonts should be bumped like this when the name of the font changes. It breaks existing font configuration (using "Inter UI" instead of the new "Inter"), and Emacs even fails to start up. If the last "Inter UI" was 3.2, maybe `inter-ui` could have been left at 3.2 and removed at some point in the future. Sorry to jump in 15 days too late.

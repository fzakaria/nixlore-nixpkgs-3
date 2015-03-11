From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add expression for Brother DS Series scanner driver
Date: Wed, 11 Mar 2015 23:00:56 +0000
Message-ID: <6766.c78391551@nixpkgs.nixlore.dev>
In-Reply-To: <6766@nixpkgs.nixlore.dev>
References: <6766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6766#issuecomment-78391551
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I switched from using `fetchurl` to `requireFile`.  That should fix item 1.

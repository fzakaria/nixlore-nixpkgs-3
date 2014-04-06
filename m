From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] substitute: Preserve newlines at the end of file
Date: Sun, 06 Apr 2014 12:33:19 +0000
Message-ID: <1982.c39667191@nixpkgs.nixlore.dev>
In-Reply-To: <1982@nixpkgs.nixlore.dev>
References: <1982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1982#issuecomment-39667191
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that would be a nice feature! It would allow us to notice when sources have changed in a way that invalidates the attempt to patch them. I don't think 'sed' can do something like that, can it?

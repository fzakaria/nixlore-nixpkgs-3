From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Bring back grub update with fixes
Date: Mon, 01 Sep 2014 06:49:02 +0000
Message-ID: <3903.c54024853@nixpkgs.nixlore.dev>
In-Reply-To: <3903@nixpkgs.nixlore.dev>
References: <3903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3903#issuecomment-54024853
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to know, I was planning to remove the line if necessary. I was hoping it would just silently let it slide since it wasn't referencing the search path. I'll add a patch to remove the search if it is unecessary.

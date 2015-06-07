From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simple EC2 user-data VM test
Date: Sun, 07 Jun 2015 02:39:34 +0000
Message-ID: <8013.c109677148@nixpkgs.nixlore.dev>
In-Reply-To: <8013@nixpkgs.nixlore.dev>
References: <8013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8013#issuecomment-109677148
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be safe to merge now, except for the fact that it contains (and depends on) #8204, which might be undesired. Can someone take a quick look and make sure the non-#8204 parts look reasonable?

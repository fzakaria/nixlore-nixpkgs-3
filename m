From: "craigem" <craigem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: raspberry pi doesn't boot without monitor attached
Date: Thu, 17 Oct 2019 04:25:44 +0000
Message-ID: <70230.c542994432@nixpkgs.nixlore.dev>
In-Reply-To: <70230@nixpkgs.nixlore.dev>
References: <70230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70230#issuecomment-542994432
X-GitHub-Login: craigem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if you write `/boot/config.txt` manually, @hexop ? 

I've found that `firmwareConfig` appears to be broken in 19.09 (see #67792 ).

From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] FreeBSD support
Date: Wed, 04 Nov 2015 16:06:55 +0000
Message-ID: <10816.c153776147@nixpkgs.nixlore.dev>
In-Reply-To: <10816@nixpkgs.nixlore.dev>
References: <10816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10816#issuecomment-153776147
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres Maybe we could merge the NetBSD and FreeBSD porting efforts, I guess it is mostly just replacing "isFreeBSD" with "isFreeBSD || isNetBSD". You could take the FreeBSD patch for nix and use it with this nixpkgs, and it might work. Then we could merge it together.

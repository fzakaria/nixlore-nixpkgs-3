From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: use provided PAM login configuration wherever possible
Date: Sat, 13 Apr 2019 23:31:15 +0000
Message-ID: <21860.c482898281@nixpkgs.nixlore.dev>
In-Reply-To: <21860@nixpkgs.nixlore.dev>
References: <21860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21860#issuecomment-482898281
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there you go. The ecryptfs stuff gets loaded through login, I double-checked that.

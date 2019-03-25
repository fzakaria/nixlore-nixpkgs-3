From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nilfs-utils: force malloc(0) realloc(0) to be valid
Date: Mon, 25 Mar 2019 23:11:37 +0000
Message-ID: <58056.c476412253@nixpkgs.nixlore.dev>
In-Reply-To: <58056@nixpkgs.nixlore.dev>
References: <58056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58056#issuecomment-476412253
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c as I understand it, yes, ideally the code itself should be patched to be portable across different libcs

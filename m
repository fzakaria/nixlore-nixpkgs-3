From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nethack cannot open file perm
Date: Thu, 21 Jun 2018 07:17:36 +0000
Message-ID: <42272.c399001210@nixpkgs.nixlore.dev>
In-Reply-To: <42272@nixpkgs.nixlore.dev>
References: <42272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42272#issuecomment-399001210
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you're right, sorry. I removed `~/.config/nethack` (which didn't contain a perm file) and it recreated it and started normally. Closing...

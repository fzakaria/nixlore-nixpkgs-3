From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: add (optionally) jack to NIX_LDFLAGS
Date: Mon, 23 Mar 2015 09:01:44 +0000
Message-ID: <6863.c84897890@nixpkgs.nixlore.dev>
In-Reply-To: <6863@nixpkgs.nixlore.dev>
References: <6863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6863#issuecomment-84897890
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it still needs the fix. You can force push here. Just make `"--enable-jack"` an empty string `""` and it will compile.

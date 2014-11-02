From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Staging is unmergeable
Date: Sun, 02 Nov 2014 15:31:46 +0000
Message-ID: <4781.c61411009@nixpkgs.nixlore.dev>
In-Reply-To: <4781@nixpkgs.nixlore.dev>
References: <4781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4781#issuecomment-61411009
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti yes all those network failures, but on nixos/trunk-combined network works. If you note, it only happens for installer tests and containers. It must be something that went into staging and broke those tests specifically.
It's not a transient failure.

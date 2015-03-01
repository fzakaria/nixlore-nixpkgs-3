From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing meld and leafpad results in conflicts
Date: Sun, 01 Mar 2015 11:56:21 +0000
Message-ID: <6595.c76593660@nixpkgs.nixlore.dev>
In-Reply-To: <6595@nixpkgs.nixlore.dev>
References: <6595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6595#issuecomment-76593660
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to fix the glib setup hook to use that simple mv instead of relying on the makefile.

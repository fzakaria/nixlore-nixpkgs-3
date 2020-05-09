From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libgccjit (for trying gccemacs)
Date: Sat, 09 May 2020 15:59:09 +0000
Message-ID: <75288.c626197062@nixpkgs.nixlore.dev>
In-Reply-To: <75288@nixpkgs.nixlore.dev>
References: <75288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75288#issuecomment-626197062
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer cracked the puzzle above: https://github.com/NixOS/nixpkgs/pull/87157#issuecomment-626040281

That will eventually work its way through staging -> staging-next -> master, at which point we'll have an operational `libgccjit`!  

Since we now have a working `libgccjit`, I'm going to resolve this ticket and open a new one with specific `gccemacs` work items here: #87400

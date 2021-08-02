From: "NasaGeek" <NasaGeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.tcltls doesn't seem to work / add tcl.withPackages
Date: Mon, 02 Aug 2021 16:35:47 +0000
Message-ID: <38406.c891167430@nixpkgs.nixlore.dev>
In-Reply-To: <38406@nixpkgs.nixlore.dev>
References: <38406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38406#issuecomment-891167430
X-GitHub-Login: NasaGeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any particularly helpful feedback other than a note that I believe the `../lib` lookup behavior is actually documented [here](https://www.tcl-lang.org/man/tcl/TclCmd/tm.htm#M12) (in the section titled `SYSTEM SPECIFIC PATHS`).

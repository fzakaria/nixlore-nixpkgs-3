From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Out of memory
Date: Sat, 28 Nov 2015 20:21:23 +0000
Message-ID: <11331.c160333284@nixpkgs.nixlore.dev>
In-Reply-To: <11331@nixpkgs.nixlore.dev>
References: <11331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11331#issuecomment-160333284
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/tmp is usually not on ram, perhaps it's your particular setup. In which case you can specify a different tmp dir.

Nix should cleanup the tmp after each built derivation unless you tell it to keep the tmp build.

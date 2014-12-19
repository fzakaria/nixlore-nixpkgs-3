From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuilding virtualbox while a virtual machine is running results into a freeze (of the host)
Date: Fri, 19 Dec 2014 15:10:19 +0000
Message-ID: <5391.c67649621@nixpkgs.nixlore.dev>
In-Reply-To: <5391@nixpkgs.nixlore.dev>
References: <5391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5391#issuecomment-67649621
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a `reloadIfChanged = false` to that service might solve the problem (or `restartIfChanged`)

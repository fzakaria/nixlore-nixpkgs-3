From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating home happens before /home is mounted
Date: Tue, 24 Feb 2015 16:01:52 +0000
Message-ID: <6481.c75784241@nixpkgs.nixlore.dev>
In-Reply-To: <6481@nixpkgs.nixlore.dev>
References: <6481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6481#issuecomment-75784241
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You must mount manually everything before doing nixos-install, not only /boot.

From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow nixos-rebuild without NIX_REMOTE=daemon
Date: Tue, 01 Dec 2015 13:46:39 +0000
Message-ID: <11384.c160974540@nixpkgs.nixlore.dev>
In-Reply-To: <11384@nixpkgs.nixlore.dev>
References: <11384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11384#issuecomment-160974540
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically with the above code, `NIX_REMOTE= nixos-rebuild` works because the empty string is honored.

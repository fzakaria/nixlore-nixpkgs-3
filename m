From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell: Can't find latest version of package even though nix-env does.
Date: Thu, 11 Dec 2014 09:01:26 +0000
Message-ID: <5289.c66590105@nixpkgs.nixlore.dev>
In-Reply-To: <5289@nixpkgs.nixlore.dev>
References: <5289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5289#issuecomment-66590105
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please paste `nix-channel --list` and `echo $NIX_PATH` for both your user and root. Also are you running `nix-shell` as root or as user for that project? This is surely a problem in your setup, not an issue. Should be discussed in the mailing list. Keeping it opened until you fix it by the way.

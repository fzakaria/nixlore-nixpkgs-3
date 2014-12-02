From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transient failure in nixos installer tests: swap.target unit fails to start
Date: Tue, 02 Dec 2014 08:42:04 +0000
Message-ID: <5193.c65198392@nixpkgs.nixlore.dev>
In-Reply-To: <5193@nixpkgs.nixlore.dev>
References: <5193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5193#issuecomment-65198392
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington you can override in `/etc/systemd/system/foo.swap.d/` and tell the orders in `[Unit]`

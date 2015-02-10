From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing `nixos-rebuild switch` because of long networking.extraHosts
Date: Tue, 10 Feb 2015 10:25:05 +0000
Message-ID: <6276.c73676755@nixpkgs.nixlore.dev>
In-Reply-To: <6276@nixpkgs.nixlore.dev>
References: <6276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6276#issuecomment-73676755
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well given it's a bash limitation we must fix the way we create that file.

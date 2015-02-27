From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add 'host' input parameter to nixos modules and nixpkgs
Date: Fri, 27 Feb 2015 12:19:51 +0000
Message-ID: <6497.c76386498@nixpkgs.nixlore.dev>
In-Reply-To: <6497@nixpkgs.nixlore.dev>
References: <6497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6497#issuecomment-76386498
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also set that host option inside `xen-domU.nix` module if it makes sense. I think that this new host parameter is overkill for this case. Just like isContainer works fine, this new parameter should be a nixos option.

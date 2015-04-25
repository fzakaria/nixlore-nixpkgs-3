From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Sat, 25 Apr 2015 09:54:00 +0000
Message-ID: <7357.c96169756@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-96169756
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat not only, it's propagatedBuildInputs that should be worse for multi-outputs, because how do you choose which libs are propagated if you have more than 2 libs built? With fixed .la and .pc, that comes automatic, with nix-support and propagated build inputs you have a problem.

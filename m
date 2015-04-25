From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Sat, 25 Apr 2015 05:51:05 +0000
Message-ID: <7357.c96135100@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-96135100
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least from the point of multiple-output changes, using `propagatedBuildInputs` is better than putting library paths into build commands, as the paths may change... but it's not too much work to fix those references afterwards; at least `${foo}` occurrences are easy to find &ndash; not all path-making styles use `${foo}`.

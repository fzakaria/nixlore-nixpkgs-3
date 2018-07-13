From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS tests are broken
Date: Fri, 13 Jul 2018 12:02:18 +0000
Message-ID: <43473.c404813155@nixpkgs.nixlore.dev>
In-Reply-To: <43473@nixpkgs.nixlore.dev>
References: <43473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43473#issuecomment-404813155
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, interesting! The NFS test is not one I usually run, I shall add it to my list :) I can definitely reproduce the issue locally. Our `nfs-utils` is pretty old, I will see if bumping it makes a difference.

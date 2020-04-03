From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support removing python from zfs/grub closure
Date: Fri, 03 Apr 2020 19:20:38 +0000
Message-ID: <84129.c608615315@nixpkgs.nixlore.dev>
In-Reply-To: <84129@nixpkgs.nixlore.dev>
References: <84129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84129#issuecomment-608615315
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks fine although I wonder what the usecase is because zfs is usually used on systems with plenty resources (RAM/storage space)

I think it's still a good goal to have packages be minimally complete. Really impactful in a  lot of cases where closure size has value.

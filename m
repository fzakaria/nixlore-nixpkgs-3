From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver: 4.3.0 -> 5.0.0 -> 5.0.1
Date: Tue, 28 Jan 2020 20:32:52 +0000
Message-ID: <78628.c579441958@nixpkgs.nixlore.dev>
In-Reply-To: <78628@nixpkgs.nixlore.dev>
References: <78628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78628#issuecomment-579441958
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- user+group: drop the current IDs?  And either assign now ones or migrate to that "dynamic" scheme of systemd?  (I'm not aware of a good way of renaming them, but I haven't looked much.)
- cache directory: the old one will just be left rotting, I guess?  I consider instead adding tmpfiles spec that removes the old one.

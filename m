From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Print old + new UID/GID when "warning: not applying GID change of group xyz"
Date: Wed, 17 Aug 2016 11:31:53 +0000
Message-ID: <9217.c240385531@nixpkgs.nixlore.dev>
In-Reply-To: <9217@nixpkgs.nixlore.dev>
References: <9217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9217#issuecomment-240385531
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch: Thanks for the reminder. It's fixed with commit 6e528893a8ccaf3fa4ad23bc0e4d18c679c1f37d ("nixos/update-users-groups.pl: print UIDs and GIDs"). and is backported to NixOS 16.03.

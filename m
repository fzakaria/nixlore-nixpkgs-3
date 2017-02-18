From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /tmp has wrong permissions on install
Date: Sat, 18 Feb 2017 22:58:53 +0000
Message-ID: <22413.c280881641@nixpkgs.nixlore.dev>
In-Reply-To: <22413@nixpkgs.nixlore.dev>
References: <22413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22413#issuecomment-280881641
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested in a VM, can confirm it happens when I create a separate partition for /tmp. Will test with just creating the dir.

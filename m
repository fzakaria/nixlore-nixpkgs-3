From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcron: 3.1.2 -> 3.2.1
Date: Sun, 05 Mar 2017 22:05:29 +0000
Message-ID: <23320.c284266926@nixpkgs.nixlore.dev>
In-Reply-To: <23320@nixpkgs.nixlore.dev>
References: <23320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23320#issuecomment-284266926
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/var/spool/fcron` was not owned by the fcron users for instance. So adding new crontabs would not have worked.

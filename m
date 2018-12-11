From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lvm2: 2.02.177 -> 2.03.01
Date: Tue, 11 Dec 2018 09:54:23 +0000
Message-ID: <51756.c446140437@nixpkgs.nixlore.dev>
In-Reply-To: <51756@nixpkgs.nixlore.dev>
References: <51756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51756#issuecomment-446140437
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lvm update also breaks `udisks1` and `udisks-glue`. The latest versions of those packages are from 2013 and 2014 and look rather outdated. Can they be removed (CC @pSub)?

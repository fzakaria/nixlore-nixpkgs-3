From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DisplayLink driver and module
Date: Wed, 31 Aug 2016 13:25:03 +0000
Message-ID: <18041.c243762634@nixpkgs.nixlore.dev>
In-Reply-To: <18041@nixpkgs.nixlore.dev>
References: <18041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18041#issuecomment-243762634
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it looks trimmed (last string is `stat("/dev/d`). Nevertheless, I don't understand what happens -- first of all, try to create `/var/log/displaylink` (it tries to access this directory) and look for other log files (I think it left something in `/tmp`)...

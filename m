From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymongo_2_9_1: Move to own file
Date: Sat, 10 Mar 2018 10:56:07 +0000
Message-ID: <36730.c372021182@nixpkgs.nixlore.dev>
In-Reply-To: <36730@nixpkgs.nixlore.dev>
References: <36730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36730#issuecomment-372021182
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This expression is only used by `dd-agent` and so should be moved there.

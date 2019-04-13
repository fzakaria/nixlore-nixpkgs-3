From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.sqlsrv & phpPackages.pdo_sqlsrv: 5.6.0 -> 5.6.1
Date: Sat, 13 Apr 2019 07:48:18 +0000
Message-ID: <59320.c482786232@nixpkgs.nixlore.dev>
In-Reply-To: <59320@nixpkgs.nixlore.dev>
References: <59320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59320#issuecomment-482786232
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggested course of action would be to use these packages on 19.03 otherwise — perhaps by putting them into a NUR repository. The main reason I could imagine to backport it after all would be a long, expensive build, meaning that the cost of using it would be brought down significantly by having it in the official binary cache.

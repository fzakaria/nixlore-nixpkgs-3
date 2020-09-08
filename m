From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 3.0.0
Date: Tue, 08 Sep 2020 21:01:33 +0000
Message-ID: <84246.c689134282@nixpkgs.nixlore.dev>
In-Reply-To: <84246@nixpkgs.nixlore.dev>
References: <84246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84246#issuecomment-689134282
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @DamienCassou I've updated the commit to the latest couchdb version and checked that it must be using the newer version of spidermonkey correctly by using ES6(fat-arrow) and ES10(Object.fromEntries) in a design document. It seems functionally good to me, please let me know if there's anything I can improve to make it suitable for merging.
Thanks,
Will Young

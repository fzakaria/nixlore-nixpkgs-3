From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cht-sh: init at unstable-2018-11-02
Date: Fri, 07 Dec 2018 14:40:35 +0000
Message-ID: <51236.c445252393@nixpkgs.nixlore.dev>
In-Reply-To: <51236@nixpkgs.nixlore.dev>
References: <51236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51236#issuecomment-445252393
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's because it re-executes itself: https://github.com/chubin/cheat.sh/blob/9595805ac68b3c096f7c51fa024dcb97a7dfac44/share/cht.sh.txt#L444

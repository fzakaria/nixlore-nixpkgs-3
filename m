From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4: init at 2017.3.1601999
Date: Thu, 13 Feb 2020 09:09:12 +0000
Message-ID: <79339.c585624577@nixpkgs.nixlore.dev>
In-Reply-To: <79339@nixpkgs.nixlore.dev>
References: <79339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79339#issuecomment-585624577
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also updated p4v.
It seems like the packages get updated in-place without changing the url though.
So e.g. the p4 package that I originally proposed did not work anymore now.
Any idea how to solve this? should we just use an older version which does not get updated anymore?

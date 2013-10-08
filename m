From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi should include MySQL as BuildInput
Date: Tue, 08 Oct 2013 11:53:36 +0000
Message-ID: <1053.c25883331@nixpkgs.nixlore.dev>
In-Reply-To: <1053@nixpkgs.nixlore.dev>
References: <1053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1053#issuecomment-25883331
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does start its own instance. Probably it doesn't find mysql with default 
settings. Does akonadi server configuration specify a path to mysql binary 
that actually exists? Like this one: 
/nix/store/ddry0pcrnkpigynz80i40vr2gcp9j5a1-mysql-5.1.69/bin/mysqld

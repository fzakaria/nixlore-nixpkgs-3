From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.15 -> 10.3.17
Date: Thu, 15 Aug 2019 12:27:59 +0000
Message-ID: <63355.c521623538@nixpkgs.nixlore.dev>
In-Reply-To: <63355@nixpkgs.nixlore.dev>
References: <63355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63355#issuecomment-521623538
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess that connector-c default libdir is `lib/mariadb` while client default is `lib` to prevent file conflicts between their packages in traditional distros. Libraries in `lib` are more useful because they can be used without configuration.

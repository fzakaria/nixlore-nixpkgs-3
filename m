From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Now builds on darwin
Date: Mon, 13 Jun 2016 16:02:39 +0000
Message-ID: <16078.c225626886@nixpkgs.nixlore.dev>
In-Reply-To: <16078@nixpkgs.nixlore.dev>
References: <16078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16078#issuecomment-225626886
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing build is php5.6, I only tested 7.0. Maybe we have to pass the [`--with-iconv-dir` option](http://php.net/manual/en/iconv.installation.php) on php5.6

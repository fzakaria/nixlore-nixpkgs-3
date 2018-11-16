From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx NixOS module: generated configuration has many superfluous newlines
Date: Fri, 16 Nov 2018 17:34:45 +0000
Message-ID: <34377.c439468656@nixpkgs.nixlore.dev>
In-Reply-To: <34377@nixpkgs.nixlore.dev>
References: <34377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34377#issuecomment-439468656
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround: view the file through `sed 's/^\s*$//' | uniq`

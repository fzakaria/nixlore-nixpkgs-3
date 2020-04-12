From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib with enableQt = false will attempt to use Qt and if Qt is imported by another package
Date: Sun, 12 Apr 2020 12:15:46 +0000
Message-ID: <85046.c612605415@nixpkgs.nixlore.dev>
In-Reply-To: <85046@nixpkgs.nixlore.dev>
References: <85046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85046#issuecomment-612605415
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

isn't that a matplotlib issue ? they shouldn't rely on an absent backend

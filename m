From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] elasticsearch-curator: init at 5.4.1
Date: Thu, 21 Dec 2017 00:31:12 +0000
Message-ID: <32905.c353222862@nixpkgs.nixlore.dev>
In-Reply-To: <32905@nixpkgs.nixlore.dev>
References: <32905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32905#issuecomment-353222862
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you split the changes to different packages into different commits, delete `pyelasticsearch` because it requires ancient version of `elasticsearch` which may not be compatible with any existing installations, and add missing `nosexcover` (and possibly other) check input(s) to `elasticsearch-curator`?

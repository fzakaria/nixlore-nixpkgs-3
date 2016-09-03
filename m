From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mark spl as broken spl on kernel 4.7 or higher
Date: Sat, 03 Sep 2016 11:45:08 +0000
Message-ID: <18251.c244541938@nixpkgs.nixlore.dev>
In-Reply-To: <18251@nixpkgs.nixlore.dev>
References: <18251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18251#issuecomment-244541938
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.versionOlder` actually also accepts versions that are equal. should i fix `lib.versionOlder` to use `!= -1` then?

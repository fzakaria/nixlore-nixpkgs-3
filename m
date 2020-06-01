From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autoupgrade fails on laptops with wi-fi
Date: Mon, 01 Jun 2020 21:42:17 +0000
Message-ID: <73945.c637129475@nixpkgs.nixlore.dev>
In-Reply-To: <73945@nixpkgs.nixlore.dev>
References: <73945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73945#issuecomment-637129475
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@callahad would you be up to opening a PR adding `network-online.target`, and the menitoned restart parameters?

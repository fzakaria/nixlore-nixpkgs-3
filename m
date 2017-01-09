From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boo language fails to build on HEAD
Date: Mon, 09 Jan 2017 04:09:22 +0000
Message-ID: <16528.c271208357@nixpkgs.nixlore.dev>
In-Reply-To: <16528@nixpkgs.nixlore.dev>
References: <16528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16528#issuecomment-271208357
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siddharthist Sure; do you think it's better to change the boo default.nix to take `mono46` as an argument, or edit the place it's invoked to pass `mono = mono46`?

From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos 16.03 gitlab won't start
Date: Wed, 06 Apr 2016 01:37:41 +0000
Message-ID: <14478.c206067173@nixpkgs.nixlore.dev>
In-Reply-To: <14478@nixpkgs.nixlore.dev>
References: <14478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14478#issuecomment-206067173
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

traced it to this commit https://github.com/NixOS/nixpkgs/commit/bcfa59bf822dc696e963d7abccfdff2e58e70525 he isnt setting the log_path like it was previously being set

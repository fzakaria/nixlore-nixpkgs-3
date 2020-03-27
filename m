From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cadical: init at 1.2.1
Date: Fri, 27 Mar 2020 23:04:19 +0000
Message-ID: <83224.r383242981@nixpkgs.nixlore.dev>
In-Reply-To: <83224@nixpkgs.nixlore.dev>
References: <83224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83224#pullrequestreview-383242981
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] all depending packages build (ran `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 83224"`)

##### Possible improvements
Maybe remove those commented-out lines.

Reviewed-by: puzzlewolf <puzzlewolf@users.noreply.github.com>

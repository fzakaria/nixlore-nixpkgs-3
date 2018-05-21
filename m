From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: use toPythonApplication
Date: Mon, 21 May 2018 18:44:54 +0000
Message-ID: <40831.r121904892@nixpkgs.nixlore.dev>
In-Reply-To: <40831@nixpkgs.nixlore.dev>
References: <40831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40831#pullrequestreview-121904892
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It does look a bit weird that the package is called from within `python-packages.nix` which isn't exactly how it should be, but I guess this is an edge case.

Reviewed-by: FRidh <FRidh@users.noreply.github.com>

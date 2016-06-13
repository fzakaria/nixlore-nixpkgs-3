From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable OverlayFS
Date: Mon, 13 Jun 2016 15:36:10 +0000
Message-ID: <15886.c225618631@nixpkgs.nixlore.dev>
In-Reply-To: <15886@nixpkgs.nixlore.dev>
References: <15886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15886#issuecomment-225618631
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan overlayfs is already available, in fact it's being used with `dockerTools`. Why do you want it builtin instead of installed as module?

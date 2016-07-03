From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mono44: Init at 4.4.1.0
Date: Sun, 03 Jul 2016 19:06:10 +0000
Message-ID: <16462.c230169672@nixpkgs.nixlore.dev>
In-Reply-To: <16462@nixpkgs.nixlore.dev>
References: <16462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16462#issuecomment-230169672
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More nitpicks: It'd be a smaller diff, and easier review, if you make the generic.nix file first, instead of introducing a full copy of the expression for 4.4 and then _later_ merge the two files.

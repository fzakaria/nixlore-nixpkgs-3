From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m32edit and x32edit: init at 3.2
Date: Sun, 27 May 2018 07:34:54 +0000
Message-ID: <40666.c392311252@nixpkgs.nixlore.dev>
In-Reply-To: <40666@nixpkgs.nixlore.dev>
References: <40666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40666#issuecomment-392311252
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `toLower` I think. See https://github.com/NixOS/nixpkgs/blob/master/lib/strings.nix#L254.

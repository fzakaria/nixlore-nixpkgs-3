From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vs bashInteractive not discoverable
Date: Sat, 30 Oct 2021 11:52:35 +0000
Message-ID: <59209.c955196868@nixpkgs.nixlore.dev>
In-Reply-To: <59209@nixpkgs.nixlore.dev>
References: <59209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59209#issuecomment-955196868
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bashInteractive` should probably be renamed to `bash` (and bashInteractive kept as a alias) and the current bash renamed to `bashWithoutReadline`

bashInteractive was added in 2007 6c6ff6f36ff26932aa730875bd237c8e37210f0e

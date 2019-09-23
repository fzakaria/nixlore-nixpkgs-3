From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VBoxClient --clipboard terminates silently
Date: Mon, 23 Sep 2019 16:21:13 +0000
Message-ID: <65542.c534174428@nixpkgs.nixlore.dev>
In-Reply-To: <65542@nixpkgs.nixlore.dev>
References: <65542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65542#issuecomment-534174428
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it does not work. Using strace reveals that it's because it can't find `libXfixes`. Submitted https://github.com/NixOS/nixpkgs/pull/69306 to fix it.

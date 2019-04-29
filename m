From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium missing desktop actions
Date: Mon, 29 Apr 2019 13:03:13 +0000
Message-ID: <58226.c487570802@nixpkgs.nixlore.dev>
In-Reply-To: <58226@nixpkgs.nixlore.dev>
References: <58226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58226#issuecomment-487570802
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should `Exec=` maybe contain the path to the binary in the nix-store?
Upstream has it like: `Exec=/usr/bin/chromium %U`

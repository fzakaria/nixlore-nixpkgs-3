From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] golangci-lint: 1.9.2 -> 1.16.0
Date: Tue, 30 Apr 2019 07:04:17 +0000
Message-ID: <58336.c487840796@nixpkgs.nixlore.dev>
In-Reply-To: <58336@nixpkgs.nixlore.dev>
References: <58336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58336#issuecomment-487840796
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I know why the hash did not work before, and now it does. Go 1.12 seems to have added a new empty file with the mods and it's changing the hash :( We should update existing packages that are affected by the 1.12 update.

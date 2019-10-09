From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: add new emulator dependencies
Date: Wed, 09 Oct 2019 23:12:36 +0000
Message-ID: <70857.c540245021@nixpkgs.nixlore.dev>
In-Reply-To: <70857@nixpkgs.nixlore.dev>
References: <70857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70857#issuecomment-540245021
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone could help test this that would be much appreciated :)

Unfortunately I don't have a test setup for the emulator atm (in the worst-case I can try to figure something out at the weekend) :o

@alexbakker thank you very much for the PR. The changes LGTM, but as stated above I can unfortunately not test/verify them atm. And as noted in https://github.com/NixOS/nixpkgs/issues/70844#issuecomment-540243423 we might have to add `dbus` and `libxcb` as well, though I assume that those are optional (given that this worked on your setup).

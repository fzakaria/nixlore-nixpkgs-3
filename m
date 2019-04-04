From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invalid instruction in libmpir
Date: Thu, 04 Apr 2019 09:50:09 +0000
Message-ID: <58950.c479830064@nixpkgs.nixlore.dev>
In-Reply-To: <58950@nixpkgs.nixlore.dev>
References: <58950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58950#issuecomment-479830064
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tg-x `--delete` deletes _reverse_ dependencies (those who depend on `mpir`). The solution mentioned by @timokau will also need to rebuild them, though.

From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password: 0.10.0 -> 1.0.0
Date: Sun, 07 Jun 2020 18:18:11 +0000
Message-ID: <88933.c640258665@nixpkgs.nixlore.dev>
In-Reply-To: <88933@nixpkgs.nixlore.dev>
References: <88933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88933#issuecomment-640258665
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Silly me... Linux variants use `fetchzip`, while darwin has `fetchurl`, due to needing to unpack a `.pkg` file. For `fetchzip`, one needs the shasum of the unpacked content. I updated the SHAs to match.

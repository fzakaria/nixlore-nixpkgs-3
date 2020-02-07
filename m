From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Fri, 07 Feb 2020 15:26:00 +0000
Message-ID: <78501.c583451632@nixpkgs.nixlore.dev>
In-Reply-To: <78501@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#issuecomment-583451632
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I don't -- though this does clean the fetcher impl used from the stdenv.mkDerivation, so the follow-ups will not be mass rebuilds.

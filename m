From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vvvvvv: init at 2.3-git-2a514b2
Date: Sun, 26 Jan 2020 14:36:37 +0000
Message-ID: <78319.c578507543@nixpkgs.nixlore.dev>
In-Reply-To: <78319@nixpkgs.nixlore.dev>
References: <78319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78319#issuecomment-578507543
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

data.zip is searched for next to `argv[0]`. I have a patch at https://github.com/v6cord/VVVVVV-CE/commit/8300615ae80c0918322e476e89bfa7368605d12d to search in the cwd, it could probably be modified pretty easily to search in a path specified at compile-time.

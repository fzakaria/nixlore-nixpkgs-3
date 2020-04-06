From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Mon, 06 Apr 2020 03:39:58 +0000
Message-ID: <61923.c609549051@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-609549051
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the opposite of what I meant.

`createDatabase` is a fine option, it allows me to get a working instance, regardless of whether it's an old machine (with an existing database) or a new machine. On the contrary, setting `createDatabase = false` would break this reproducibility; that's why your advice of setting `createDatabase = false` is not a solution.

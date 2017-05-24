From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We have too many wine editions
Date: Wed, 24 May 2017 01:06:20 +0000
Message-ID: <26041.c303585947@nixpkgs.nixlore.dev>
In-Reply-To: <26041@nixpkgs.nixlore.dev>
References: <26041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26041#issuecomment-303585947
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, I'd propose two hydra builds:

- `sysadminsWine`: The minimal configuration to support our dependent packages and run boring apps like MS Word reasonably well.
- `gamersWine`: `wineFull` + `staging` + `wineWow`

(please don't call any actual packages "sysadmin swine" or "gamer swine" ;-) )

From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] kde_applications: 19.04.1 -> 19.08.0; kdeFrameworks: 5.58 -> 5.61; plasma-5: 5.15.5 -> 5.16.4
Date: Fri, 16 Aug 2019 13:31:19 +0000
Message-ID: <65561.c522009594@nixpkgs.nixlore.dev>
In-Reply-To: <65561@nixpkgs.nixlore.dev>
References: <65561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65561#issuecomment-522009594
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About 3400620cc37aad3cabb37d68ae23e4481e425d77 I am not quite sure how it should work. The similar cmake option `NIXPKGS_POSTGRES_PG_CTL` was already set to an empty string, so I did the same for the new `NIXPKGS_POSTGRES_PG_UPGRADE`.

Does it mean this will compile but not work ?

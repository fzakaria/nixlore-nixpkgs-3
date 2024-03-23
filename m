From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetch source and log hash when hash is missing instead of exploding
Date: Sat, 23 Mar 2024 17:27:43 +0000
Message-ID: <79077.c2016554351@nixpkgs.nixlore.dev>
In-Reply-To: <79077@nixpkgs.nixlore.dev>
References: <79077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79077#issuecomment-2016554351
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

proper solution is `lib.fakeHash`, which i believe gets automatically used whenever a hash is set to `""`.

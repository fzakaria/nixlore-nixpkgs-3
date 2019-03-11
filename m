From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Flexibee accounting system, initial commit
Date: Mon, 11 Mar 2019 17:08:38 +0000
Message-ID: <56336.c471631952@nixpkgs.nixlore.dev>
In-Reply-To: <56336@nixpkgs.nixlore.dev>
References: <56336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56336#issuecomment-471631952
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We typically don't have a `/usr` folder. Likely it should be fine to just move it's contents (`share`) directly into `$out`.

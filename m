From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the browser `next`
Date: Wed, 11 Sep 2019 07:49:14 +0000
Message-ID: <68453.c530264785@nixpkgs.nixlore.dev>
In-Reply-To: <68453@nixpkgs.nixlore.dev>
References: <68453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68453#issuecomment-530264785
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c oups, sorry! I added missing files and reworked the commit flow. 
I patch the package `iolib` which was already packaged. So, i prefer to add this patch in a separated commit.
I thought the `sqlite` package was also already existing, which is actually not the case. I squashed this commit into the main `lispPacakges` commit.

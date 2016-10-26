From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip broken on 16.09
Date: Wed, 26 Oct 2016 08:07:01 +0000
Message-ID: <19469.c256277923@nixpkgs.nixlore.dev>
In-Reply-To: <19469@nixpkgs.nixlore.dev>
References: <19469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19469#issuecomment-256277923
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's an old expression. We need to get rid of `pythonPath`, and use `python.withPackages` instead.

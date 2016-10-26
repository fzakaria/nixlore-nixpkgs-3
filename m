From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip broken on 16.09
Date: Wed, 26 Oct 2016 08:23:16 +0000
Message-ID: <19469.c256281198@nixpkgs.nixlore.dev>
In-Reply-To: <19469@nixpkgs.nixlore.dev>
References: <19469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19469#issuecomment-256281198
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need to get rid of pythonPath, and use python.withPackages instead.

Though maybe not, because `hplip` provides Python modules itself.

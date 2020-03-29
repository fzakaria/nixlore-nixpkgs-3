From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.python3: fix build
Date: Sun, 29 Mar 2020 10:24:01 +0000
Message-ID: <83663.c605614834@nixpkgs.nixlore.dev>
In-Reply-To: <83663@nixpkgs.nixlore.dev>
References: <83663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83663#issuecomment-605614834
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note `import struct` is broken though. `pip` for example does not function because of this.

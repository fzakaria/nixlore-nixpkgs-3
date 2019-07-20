From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: fix build on darwin with upstream patch
Date: Sat, 20 Jul 2019 07:46:02 +0000
Message-ID: <65086.c513445929@nixpkgs.nixlore.dev>
In-Reply-To: <65086@nixpkgs.nixlore.dev>
References: <65086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65086#issuecomment-513445929
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

up to 1000 packages is a lot but not that bad. Darwin bootstrapping is currently broken on staging-next and staging. Considering this isn't a critical fix it can just wait in staging-next :)

From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.manhole: init at 1.5.0
Date: Thu, 13 Dec 2018 09:08:29 +0000
Message-ID: <51929.c446894085@nixpkgs.nixlore.dev>
In-Reply-To: <51929@nixpkgs.nixlore.dev>
References: <51929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51929#issuecomment-446894085
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed `!stdenv.isDarwin` to `stdenv.isLinux`. Should be done now.

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: fix binutils path on Darwin
Date: Sat, 12 May 2018 14:28:55 +0000
Message-ID: <40360.c388558944@nixpkgs.nixlore.dev>
In-Reply-To: <40360@nixpkgs.nixlore.dev>
References: <40360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40360#issuecomment-388558944
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are the subs necessary in the first place? install_name_tool is aleeady in stdenv.

From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchbower: ability to fetch local package
Date: Wed, 19 Oct 2016 12:47:07 +0000
Message-ID: <19644.c254801910@nixpkgs.nixlore.dev>
In-Reply-To: <19644@nixpkgs.nixlore.dev>
References: <19644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19644#issuecomment-254801910
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, hopefully not. I have changed `bower2nix` so that it can recursively generate dependencies of the relative paths. All that remains is to be able to fetch `../foo`.

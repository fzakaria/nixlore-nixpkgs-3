From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aescrypt: fix darwin build
Date: Sat, 26 May 2018 20:55:54 +0000
Message-ID: <41111.c392287618@nixpkgs.nixlore.dev>
In-Reply-To: <41111@nixpkgs.nixlore.dev>
References: <41111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41111#issuecomment-392287618
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `CC ?= gcc` is what I want per https://stackoverflow.com/questions/448910/what-is-the-difference-between-the-gnu-makefile-variable-assignments-a and https://www.gnu.org/software/make/manual/make.html#Using-Variables

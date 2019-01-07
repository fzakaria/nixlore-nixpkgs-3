From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: cross-build
Date: Mon, 07 Jan 2019 21:44:03 +0000
Message-ID: <51831.c452092612@nixpkgs.nixlore.dev>
In-Reply-To: <51831@nixpkgs.nixlore.dev>
References: <51831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51831#issuecomment-452092612
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `file`, `libzip` and `xxHash` to cutters `buildInputs` fixes the build. Not sure if it should be `propagatedBuildInputs` of r2 instead.

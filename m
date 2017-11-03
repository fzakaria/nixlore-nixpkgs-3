From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: fix release checksum
Date: Fri, 03 Nov 2017 10:20:17 +0000
Message-ID: <31177.c341665335@nixpkgs.nixlore.dev>
In-Reply-To: <31177@nixpkgs.nixlore.dev>
References: <31177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31177#issuecomment-341665335
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By release tarball you mean https://github.com/amadvance/snapraid/releases/download/v11.1/snapraid-11.1.tar.gz ? Note that by using `fetchFromGitHub` you aren't downloading that but rather https://github.com/amadvance/snapraid/archive/v11.1.tar.gz + unpacking it.

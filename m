From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypifw: fix cross 'builds'
Date: Fri, 03 Aug 2018 12:46:13 +0000
Message-ID: <44349.c410242514@nixpkgs.nixlore.dev>
In-Reply-To: <44349@nixpkgs.nixlore.dev>
References: <44349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44349#issuecomment-410242514
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or actually, both should be done, they are not mutually exclusive. `tar xf data.tar.xz` will break if the archive format changes from xz to something else.

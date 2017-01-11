From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 17
Date: Wed, 11 Jan 2017 13:26:03 +0000
Message-ID: <21803.c271867640@nixpkgs.nixlore.dev>
In-Reply-To: <21803@nixpkgs.nixlore.dev>
References: <21803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21803#issuecomment-271867640
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obviously these were not real syntax error but undefined functions. Adding a `pkgconfig` dependency fixed them nicely.

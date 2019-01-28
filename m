From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buku: 3.8 -> 4.1
Date: Mon, 28 Jan 2019 23:24:40 +0000
Message-ID: <54838.c458343243@nixpkgs.nixlore.dev>
In-Reply-To: <54838@nixpkgs.nixlore.dev>
References: <54838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54838#issuecomment-458343243
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran that patchset on nixos-18.09 without problems, but I forgot to test it against nixos-unstable. Sorry.

The dateparser seems to be broken, which have already been addressed in #52766 a month ago. I will update this PR, when #52766 is fixed.

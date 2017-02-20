From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer tests fail with random errors
Date: Mon, 20 Feb 2017 18:01:26 +0000
Message-ID: <23020.c281145574@nixpkgs.nixlore.dev>
In-Reply-To: <23020@nixpkgs.nixlore.dev>
References: <23020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23020#issuecomment-281145574
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Maybe it could be a filesystem problem after all if the ones that cause problems don't have inodes that fit in 32-bits unlike they often do in ext4 (which is what I have).

Does this branch show funky/random behaviour on the directory listing hack I added? https://github.com/dezgeg/nixpkgs/tree/install-debug-hack

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python37Packages.py3status: Fix prefetch replacements
Date: Sun, 17 Nov 2019 16:44:10 +0000
Message-ID: <62645.c554763908@nixpkgs.nixlore.dev>
In-Reply-To: <62645@nixpkgs.nixlore.dev>
References: <62645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62645#issuecomment-554763908
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guserav this is a leaf package (not being used by other python packages), so if you want, you can reopen this PR, but just make py3status an entry in `all-packages.nix` and move it out of python-modules.

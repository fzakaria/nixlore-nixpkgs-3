From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook-xsl-{nons,ns}: migrate aliases from all-packages to aliases.nix, fix evaluation errors
Date: Tue, 22 Dec 2026 17:04:49 +0000
Message-ID: <605197.c7960015724@nixpkgs.nixlore.dev>
In-Reply-To: <605197@nixpkgs.nixlore.dev>
References: <605197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605197#issuecomment-7960015724
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters it was the function called without required argument from allowAliases = false;

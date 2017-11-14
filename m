From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: 56.0.2 -> 57.0 [Security fixes]
Date: Tue, 14 Nov 2017 14:34:51 +0000
Message-ID: <31661.c344277352@nixpkgs.nixlore.dev>
In-Reply-To: <31661@nixpkgs.nixlore.dev>
References: <31661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31661#issuecomment-344277352
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Yes, Firefox always depends on the latest NSPR and NSS. The configure script checks the version.

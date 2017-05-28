From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonotic: fix audio
Date: Sun, 28 May 2017 14:29:13 +0000
Message-ID: <26182.c304518555@nixpkgs.nixlore.dev>
In-Reply-To: <26182@nixpkgs.nixlore.dev>
References: <26182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26182#issuecomment-304518555
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hang on, might be a silly mistake that prevents this from fixing xonotic-glx.

EDIT: It was. Now both should work. FWIW, https://github.com/NixOS/patchelf/pull/123 should make the previous version work too.

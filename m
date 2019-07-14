From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: 67.0.4 -> 68.0, firefox-esr: 60.7.2esr -> 68.0esr, rust-cbindgen: 0.8.3 -> 0.8.7
Date: Sun, 14 Jul 2019 14:28:58 +0000
Message-ID: <64733.c511207526@nixpkgs.nixlore.dev>
In-Reply-To: <64733@nixpkgs.nixlore.dev>
References: <64733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64733#issuecomment-511207526
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. I would remove the patch and just have a conditional postPatch statement that removes the artifacts. I am boarding a plane home right now and will review this in ~6h.

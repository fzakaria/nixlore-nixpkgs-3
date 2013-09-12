From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esniper: fix build on darwin
Date: Thu, 12 Sep 2013 22:48:34 +0000
Message-ID: <934.c24361851@nixpkgs.nixlore.dev>
In-Reply-To: <934@nixpkgs.nixlore.dev>
References: <934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/934#issuecomment-24361851
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: Yeah, it's a bit confusing, but curl only needed to be rebuilt with `libssh2` for `esniper` (didn't fail this way on anything else).

From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Wed, 20 Feb 2019 21:13:09 +0000
Message-ID: <55998.c465756282@nixpkgs.nixlore.dev>
In-Reply-To: <55998@nixpkgs.nixlore.dev>
References: <55998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55998#issuecomment-465756282
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, just wow.

I found the commit which introduced the build failure for dmd: ca1062ea24d7d78ddec59400518fd4bbf7caa685

It's a changed documentation/comment in the make-wrapper. :dizzy_face:

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: don't skip post-hooks
Date: Wed, 30 Dec 2015 10:35:52 +0000
Message-ID: <12032.c167974827@nixpkgs.nixlore.dev>
In-Reply-To: <12032@nixpkgs.nixlore.dev>
References: <12032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12032#issuecomment-167974827
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, that is counter-intuitive. Particularly considering the fact that pre hooks _are_ run.

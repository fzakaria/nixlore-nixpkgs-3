From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sonic-pi does not build
Date: Sun, 12 Jun 2016 14:10:44 +0000
Message-ID: <16143.c225437116@nixpkgs.nixlore.dev>
In-Reply-To: <16143@nixpkgs.nixlore.dev>
References: <16143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16143#issuecomment-225437116
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my understanding, this happens because the linker cannot find the appropriate stdlib for cpp11... but I might be wrong here.

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs: have Hydra build ghcjs packages
Date: Tue, 02 Feb 2016 00:28:58 +0000
Message-ID: <12739.c178272133@nixpkgs.nixlore.dev>
In-Reply-To: <12739@nixpkgs.nixlore.dev>
References: <12739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12739#issuecomment-178272133
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is correct in the sense that it achieves what it intends to do. I worry about https://github.com/NixOS/nixpkgs/issues/12203, though, because this will add another ~7000 builds to the jobset, most of which will probably fail.

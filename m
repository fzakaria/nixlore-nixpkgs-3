From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Mon, 24 Jun 2019 18:20:06 +0000
Message-ID: <63494.c505123016@nixpkgs.nixlore.dev>
In-Reply-To: <63494@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#issuecomment-505123016
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think this is good to go. I managed to substitute for absolute paths in the `why3` using a generated `awk` script, and I think it works, so now I don't have to install the provers. I've squashed everything into one commit.

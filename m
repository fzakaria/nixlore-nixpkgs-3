From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rustcBeta: Fix build
Date: Thu, 28 Jul 2016 08:54:08 +0000
Message-ID: <17316.c235838013@nixpkgs.nixlore.dev>
In-Reply-To: <17316@nixpkgs.nixlore.dev>
References: <17316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17316#issuecomment-235838013
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Can we just skip the `patchelf` calls on darwin? Could you try commenting them out and see if everything builds for you?

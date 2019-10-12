From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envelope: init at 0.0.4
Date: Sat, 12 Oct 2019 09:14:08 +0000
Message-ID: <70763.c541305149@nixpkgs.nixlore.dev>
In-Reply-To: <70763@nixpkgs.nixlore.dev>
References: <70763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70763#issuecomment-541305149
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you add `doCheck = true;` so we can run the test?
> 
>     * https://github.com/cjfloss/envelope/blob/master/tests/meson.build#L33

Interestingly the test failed to validate the appdata file. I updated the PR with the failed test but I have no clue about what I should do to correct it.

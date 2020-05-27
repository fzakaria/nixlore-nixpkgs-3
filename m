From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinnwand: init at 1.1.0
Date: Wed, 27 May 2020 14:43:40 +0000
Message-ID: <88995.c634709564@nixpkgs.nixlore.dev>
In-Reply-To: <88995@nixpkgs.nixlore.dev>
References: <88995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88995#issuecomment-634709564
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, currently this is the only package needing tornado 6, so I added the overwrite into the application expression.

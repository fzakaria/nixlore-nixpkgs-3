From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eggnog-mapper: init at 1.0.3
Date: Sat, 13 Apr 2019 01:13:27 +0000
Message-ID: <58905.c482763702@nixpkgs.nixlore.dev>
In-Reply-To: <58905@nixpkgs.nixlore.dev>
References: <58905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58905#issuecomment-482763702
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. For the moment, I think it's better to make both of them dependencies for the user's convenience.

I added `makeWrapper` arguments to ensure `eggnog-mapper` finds the right binaries.

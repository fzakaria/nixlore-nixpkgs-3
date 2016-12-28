From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM recently broke loging in i3
Date: Wed, 28 Dec 2016 17:01:30 +0000
Message-ID: <21353.c269506278@nixpkgs.nixlore.dev>
In-Reply-To: <21353@nixpkgs.nixlore.dev>
References: <21353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21353#issuecomment-269506278
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr I've just git bisected the problem and I've seen it was introduced by commit ca1e677 (upgrading SDDM from 0.13.0 to 0.14.0).

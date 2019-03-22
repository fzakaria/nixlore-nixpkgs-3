From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [soundkonverter] init at 3.0.1
Date: Fri, 22 Mar 2019 14:22:56 +0000
Message-ID: <57793.c475639977@nixpkgs.nixlore.dev>
In-Reply-To: <57793@nixpkgs.nixlore.dev>
References: <57793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57793#issuecomment-475639977
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you said offline to me, the translation file actually landed in the nix profile,
so the problem here is not about wrong outputs but soundkonverter not building the correct path, when looking for translation files.

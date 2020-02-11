From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source-han-{sans,serif,mono}: {update,refactor,init}
Date: Tue, 11 Feb 2020 03:08:45 +0000
Message-ID: <79776.c584461176@nixpkgs.nixlore.dev>
In-Reply-To: <79776@nixpkgs.nixlore.dev>
References: <79776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79776#issuecomment-584461176
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any specific recommendation for Linux in that document (but maybe I'm missing it?), just notes that lots of font engines don't handle the Super OTCs well – I think that's probably out of date, since I've had no problems with it in my testing so far, and if anything the results for multilingual content are better. Custom fontconfig does potentially need adjusting to use the generic `Source Han …` aliases without the language code, though. [This upstream issue](https://github.com/googlefonts/noto-cjk/issues/85) for Noto CJK (which is almost identical to Source Han) suggests that Super OTCs would be recommended for Linux if there were any concrete recommendations.

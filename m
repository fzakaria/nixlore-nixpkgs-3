From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules: eliminate BUNDLE_PATH
Date: Tue, 03 Mar 2020 17:13:05 +0000
Message-ID: <81612.c594063530@nixpkgs.nixlore.dev>
In-Reply-To: <81612@nixpkgs.nixlore.dev>
References: <81612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81612#issuecomment-594063530
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like that approach, I'm just worrying this will break if a user has set `BUNDLE_PATH` in their environment, since this won't remove it. So maybe it'd be safest to actively delete it from the env?

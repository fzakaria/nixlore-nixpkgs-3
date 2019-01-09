From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Wed, 09 Jan 2019 20:13:05 +0000
Message-ID: <53300.c452840643@nixpkgs.nixlore.dev>
In-Reply-To: <53300@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#issuecomment-452840643
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to push changing the name/version of the engines. I thought it better to move the engine name part in the version, since whether it is release, playtest or bleed is saying something about the OpenRA version, not the name.

@veprbl I am sorry this push undid the results of the requested builds, but I checked before pushing and they all passed except for the Darwin builds, which where neutral since they did not apply.

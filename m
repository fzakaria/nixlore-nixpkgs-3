From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rethink CI
Date: Mon, 15 Feb 2016 13:13:42 +0000
Message-ID: <12968.c184201062@nixpkgs.nixlore.dev>
In-Reply-To: <12968@nixpkgs.nixlore.dev>
References: <12968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12968#issuecomment-184201062
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh so you are basing off of the channel. Yeah, that could slow down and create conflicts. Is there a way to base off something else? Because IIUC all of the packages are still built, they just aren't passing other tests. Although I guess that is kinda what we want. Yeah, I don't know if there is an idea answer here.

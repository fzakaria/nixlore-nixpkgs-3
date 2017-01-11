From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: substituteInPlace: no warning when "--replace" doesn't match
Date: Wed, 11 Jan 2017 19:32:09 +0000
Message-ID: <21195.c271970217@nixpkgs.nixlore.dev>
In-Reply-To: <21195@nixpkgs.nixlore.dev>
References: <21195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21195#issuecomment-271970217
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO this should actually be an error, similar to the change that made the `substitute*` error out on files that don't exist. (#18019, #9744)

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boohu: switching to termbox-go build
Date: Sun, 16 Jun 2019 22:43:02 +0000
Message-ID: <62044.c502491985@nixpkgs.nixlore.dev>
In-Reply-To: <62044@nixpkgs.nixlore.dev>
References: <62044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62044#issuecomment-502491985
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir In short: initially I wanted to give up unnecessary dependencies, but the use of _termbox-go_ is provided by the developers by default. I tried and the game is really nicer with it than using only the standard _go_ libraries. Also, I wanted to align with the new package I've recently created (#62030 This is a new roguelike, a fork of the **boohu**). :alien:

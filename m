From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snippetpixie: 1.2.2 -> 1.3.1
Date: Tue, 03 Mar 2020 20:05:36 +0000
Message-ID: <81554.c594142695@nixpkgs.nixlore.dev>
In-Reply-To: <81554@nixpkgs.nixlore.dev>
References: <81554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81554#issuecomment-594142695
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems you using wnck makes this not work with wayland. Guess that's reworking to do in the future.

Yeah, it's a pain, needed more robust window activation notifications to be able to implement the new trigger key checking for apps that aren't very accessibility savvy, hope to find a better solution in the future.

Thanks for the PR review @worldofpeace, much appreciated.

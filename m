From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to adjust laptop monitor brightness with plasma 5.16
Date: Mon, 07 Oct 2019 13:50:55 +0000
Message-ID: <69150.c539021178@nixpkgs.nixlore.dev>
In-Reply-To: <69150@nixpkgs.nixlore.dev>
References: <69150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69150#issuecomment-539021178
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bkchr That very can be a standard 30s timeout of waiting on some not working (or not reachable, like because of the lack of rights) system to respond. Then timeout goes off, and it goes into `else` case, and you have some `else` possibility through another system component. I am just high-level guessing using probability here of course.

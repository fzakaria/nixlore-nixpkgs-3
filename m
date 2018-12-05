From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra-ura: init at 407
Date: Wed, 05 Dec 2018 04:40:29 +0000
Message-ID: <51530.c444356465@nixpkgs.nixlore.dev>
In-Reply-To: <51530@nixpkgs.nixlore.dev>
References: <51530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51530#issuecomment-444356465
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fusion809 Like we discussed before, the problem has to do with mono when run from a shell. Setting `TERM=xterm` solves it. I planned to add to the wrapper, but forgot about it. It's now been added to the wrapper. Thank you for reminding me!

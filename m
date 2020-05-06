From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird graphical glitches
Date: Wed, 06 May 2020 08:45:39 +0000
Message-ID: <86212.c624519908@nixpkgs.nixlore.dev>
In-Reply-To: <86212@nixpkgs.nixlore.dev>
References: <86212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86212#issuecomment-624519908
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, all my game is up to date (with nixos-unstable-small), however, I bissected the error, and found that it correspond with "implement sdma for GF9" (082d1c168649edc6dc0f83e452347011905713d8) on mesa. I will report an error here.

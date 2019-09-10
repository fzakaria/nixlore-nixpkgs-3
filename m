From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix desktop tests
Date: Tue, 10 Sep 2019 13:00:38 +0000
Message-ID: <68392.c529923018@nixpkgs.nixlore.dev>
In-Reply-To: <68392@nixpkgs.nixlore.dev>
References: <68392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68392#issuecomment-529923018
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized that certain DE's enable pulseaudio which in turn enables sound. Probably why in certain cases it wasn't failing.

> I do wonder if we shouldn't default sound to enabled when a DE is activated.

It's only like that for certain modules with pulseaudio.

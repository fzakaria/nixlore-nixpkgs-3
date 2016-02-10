From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Wed, 10 Feb 2016 14:26:31 +0000
Message-ID: <12203.c182396565@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-182396565
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ttuegel thought that too until he ran some tests and found that read performance was a major factor

On my spinning-disk machine, I got 2 orders of magnitude speed-up (consistent over multiple trials) just from moving my Nixpkgs clone onto tmpfs.

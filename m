From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Wed, 25 Nov 2015 13:01:20 +0000
Message-ID: <7701.c159601026@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-159601026
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it with `--option build-use-substitutes false`, just in case. I've used vala with pkgconfig and glib for a quick hello world, and worked fine.

Vala closure size is still 535mb (not! see edit below), just like master. Is that normal because it doesn't have multi outputs?

EDIT: sorry wrong `du` command :D it went from 288mb to 45mb. Amazing!

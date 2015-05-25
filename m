From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix SHA for pasystray.
Date: Mon, 25 May 2015 18:14:13 +0000
Message-ID: <7976.c105284085@nixpkgs.nixlore.dev>
In-Reply-To: <7976@nixpkgs.nixlore.dev>
References: <7976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7976#issuecomment-105284085
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest using `fetchFromGitHub`, which uses `fetchzip` but also abstracts out common things, so if issues arise in future we can fix (almost) all GH fetches in one place.

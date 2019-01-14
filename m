From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Python library wrappers
Date: Mon, 14 Jan 2019 23:03:02 +0000
Message-ID: <53816.c454194729@nixpkgs.nixlore.dev>
In-Reply-To: <53816@nixpkgs.nixlore.dev>
References: <53816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53816#issuecomment-454194729
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh what do you think? https://github.com/timokau/python-inject

It injects a call to `exec()`, which makes it possible to insert arbitrary python code anywhere and execute it without polluting the environment.

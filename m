From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix GTK dependencies in wrappers
Date: Tue, 21 Mar 2017 20:28:19 +0000
Message-ID: <24133.c288208039@nixpkgs.nixlore.dev>
In-Reply-To: <24133@nixpkgs.nixlore.dev>
References: <24133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24133#issuecomment-288208039
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With removed `qt5.env` I don't have this path anymore.

EDIT: looking at `strace` logs: 5.8.0 loaded a platform plugin from my system environment and predictably crashed then.

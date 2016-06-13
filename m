From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] accountsservice: refactor package and service
Date: Mon, 13 Jun 2016 16:15:01 +0000
Message-ID: <15893.c225630425@nixpkgs.nixlore.dev>
In-Reply-To: <15893@nixpkgs.nixlore.dev>
References: <15893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15893#issuecomment-225630425
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda no I think that's all, note that the more complex patch would be just an `if (getenv("NIXOS_USERS_PURE")) throw ...`.

I'm fine either ways honestly, but I guess I'd prefer the env variable slightly more.

EDIT: If the env variable is harder to get working, like patching the systemd file or the dbus file ecc. to get the right environment, then it's fine to recompile the package of course.

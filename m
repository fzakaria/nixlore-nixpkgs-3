From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: split name into pname/version for unstable packages
Date: Mon, 18 May 2020 09:15:00 +0000
Message-ID: <88023.c630054336@nixpkgs.nixlore.dev>
In-Reply-To: <88023@nixpkgs.nixlore.dev>
References: <88023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88023#issuecomment-630054336
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems there are good reasons to stick with a) for now until a better mechanism is invented. Once this is merged, I'll send a followup PR which moves the `unstable` part from `version` to `pname` in the remaining 316 packages.

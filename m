From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunner-pass: init at version v1.3.0
Date: Mon, 26 Mar 2018 07:02:03 +0000
Message-ID: <37494.c376065793@nixpkgs.nixlore.dev>
In-Reply-To: <37494@nixpkgs.nixlore.dev>
References: <37494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37494#issuecomment-376065793
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis It is the recommended way? Because It would be more robust (not source code dependent) to set the `PATH` with `makeWrapper`.

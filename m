From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv7l-linux: add a beagleboard.org kernel + platform.
Date: Fri, 03 Nov 2017 17:50:30 +0000
Message-ID: <31110.c341778871@nixpkgs.nixlore.dev>
In-Reply-To: <31110@nixpkgs.nixlore.dev>
References: <31110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31110#issuecomment-341778871
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the most intuitive thing would be to specify a default, overridable kernel in the platform config.

Anyway, I will make these changes and update the PR.

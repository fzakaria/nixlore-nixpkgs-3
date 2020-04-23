From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: Make it possible to use exec in extraSessionCommands
Date: Thu, 23 Apr 2020 20:34:22 +0000
Message-ID: <85783.c618652855@nixpkgs.nixlore.dev>
In-Reply-To: <85783@nixpkgs.nixlore.dev>
References: <85783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85783#issuecomment-618652855
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll merge it as this should be fine (at least I hope no one used an unconditional `exec` in `extraSessionCommands` to re-execute the script :o - but that's hopefully very unlikely and the only regression I could think of).

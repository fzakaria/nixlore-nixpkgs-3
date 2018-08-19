From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: disable hardware-specific code
Date: Sun, 19 Aug 2018 15:50:29 +0000
Message-ID: <45299.c414136619@nixpkgs.nixlore.dev>
In-Reply-To: <45299@nixpkgs.nixlore.dev>
References: <45299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45299#issuecomment-414136619
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think the problem would only occur when the wrong builder picks up gf2x and then only when the users machine is pretty old. Given the short remaining lifetime of 18.03, I'm not sure if a backport is worth it. In either case I recently dislocated my shoulder and won't be able to do it myself.

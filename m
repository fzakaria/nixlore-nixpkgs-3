From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restart nscd (if running) when interface comes up
Date: Sun, 23 Feb 2014 16:57:39 +0000
Message-ID: <1814.c35836302@nixpkgs.nixlore.dev>
In-Reply-To: <1814@nixpkgs.nixlore.dev>
References: <1814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1814#issuecomment-35836302
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're absolutely right, a reload is what we really want to do. What I can't figure out is what happens if you `systemctl reload` a service that isn't running. I'll update this pull request once I figure it out.

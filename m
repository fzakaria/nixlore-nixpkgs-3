From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use HTTPS for all URLs
Date: Thu, 10 Mar 2016 17:24:30 +0000
Message-ID: <13809.c194966003@nixpkgs.nixlore.dev>
In-Reply-To: <13809@nixpkgs.nixlore.dev>
References: <13809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13809#issuecomment-194966003
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sha256 hashes doesn't make HTTPS worthless, and indeed agree it would be valuable to prefer HTTPS. It might be good to add this to a linter, or a PR review checklist (is there such a thing?) and work on it going forward. While I'm not sure updating all existing http URLs is important enough to drop everything and implement, I would bet such a PR would be accepted.

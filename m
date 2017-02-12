From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taskserver not updating it's config
Date: Sun, 12 Feb 2017 17:53:15 +0000
Message-ID: <22705.c279235425@nixpkgs.nixlore.dev>
In-Reply-To: <22705@nixpkgs.nixlore.dev>
References: <22705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22705#issuecomment-279235425
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with adding the options to the cli invocation. Seems to be the best solution. It could also break running systems when people have changed their config, but since I'm the first person to notice this behavior I don't think that many people are using taskserver right now. Maybe we could include a warning output when a config file is found?

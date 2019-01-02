From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gitlab-runner: Allow reload instead of restart on configuration change
Date: Wed, 02 Jan 2019 12:15:52 +0000
Message-ID: <53048.c450849575@nixpkgs.nixlore.dev>
In-Reply-To: <53048@nixpkgs.nixlore.dev>
References: <53048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53048#issuecomment-450849575
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you currently register a runner with the current module? The `token` setting in the config is different from the **Registration Token** in the UI. This is why I ended up rewriting the module to do auto-registration as I couldn't even figure out how to get this one to work in the first place.  I'm up for upstreaming my changes, however I don't think that has to block this PR.

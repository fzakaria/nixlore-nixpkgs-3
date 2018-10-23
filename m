From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Tue, 23 Oct 2018 17:04:05 +0000
Message-ID: <48829.c432333771@nixpkgs.nixlore.dev>
In-Reply-To: <48829@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#issuecomment-432333771
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Git isn't really required. You can set 'sway-version' in meson flags. I'm not sure how it would work just including git since it won't have the git directory to determine the version tag/commit.

See 7307d80 

> @Synthetica9 thanks for asking Drew, you can remove meta.broken = true then.

See https://github.com/NixOS/nixpkgs/pull/48869

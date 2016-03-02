From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix unrecognized "--with-curlwrappers" configure flag on PHP >= 5.5
Date: Wed, 02 Mar 2016 17:50:43 +0000
Message-ID: <11742.c191348208@nixpkgs.nixlore.dev>
In-Reply-To: <11742@nixpkgs.nixlore.dev>
References: <11742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11742#issuecomment-191348208
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the warning message during the configuration phase really that much of a problem? If it doesn't affect the build, this PR seems to increase complexity for no real benefit. What do you think?

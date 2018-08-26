From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Sun, 26 Aug 2018 22:56:03 +0000
Message-ID: <39329.c416079029@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-416079029
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for your browser, I removed the comment since I thought it was irrelevant; I hadn't read thoroughly the initrd SSH test and thought they were linked. AFAIUI, the specific tests don't test stage-1, right?

If it turns out to be relevant, maybe at first building the to allow multiple stateVersion, and in the future when deemed appropriate it can be disabled. Having the plumbing will allow future changes requiring stateVersion to be more easily tested, hopefully.

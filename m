From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Tue, 28 Mar 2017 20:16:38 +0000
Message-ID: <22098.c289891030@nixpkgs.nixlore.dev>
In-Reply-To: <22098@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#issuecomment-289891030
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can squash in a bit, but thought I'd make it easier to spot the new changes for now.

Experimentally removed 'dontStrip', we'll see how this goes (go go gadget compiler!).  If it doesn't break my use of Swift I'm thinking that we ship this way--if and when someone encounters breakage we can add the 'dontStrip' workaround.

Sound good?

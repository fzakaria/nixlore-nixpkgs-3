From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc service: init
Date: Tue, 22 Nov 2016 01:51:48 +0000
Message-ID: <20429.c262124689@nixpkgs.nixlore.dev>
In-Reply-To: <20429@nixpkgs.nixlore.dev>
References: <20429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20429#issuecomment-262124689
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the CI is fixed now. This now correctly boots up at startup, probably as a result of changing `requires` to `after` earlier, so everything appears to be working now.

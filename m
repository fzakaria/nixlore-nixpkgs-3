From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy-mpris: init at 1.3.1
Date: Sun, 25 Jun 2017 11:39:21 +0000
Message-ID: <26830.c310897783@nixpkgs.nixlore.dev>
In-Reply-To: <26830@nixpkgs.nixlore.dev>
References: <26830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26830#issuecomment-310897783
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this after I opened the PR, I looked a bit at other packages using DBus/MPRIS, but didn't find a solution _yet_.
How can this be fixed?
Should `DISPLAY` be passed on to the environment of the package?

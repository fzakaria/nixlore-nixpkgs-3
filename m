From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent module: run in foreground as upstream recommends
Date: Wed, 27 Apr 2016 15:17:35 +0000
Message-ID: <14994.c215117473@nixpkgs.nixlore.dev>
In-Reply-To: <14994@nixpkgs.nixlore.dev>
References: <14994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14994#issuecomment-215117473
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I agree that readiness without an explicit protocol is hopeless in general. I disagree that the potential for run-time failures invalidates readiness, though. My understanding is that readiness mainly factors into the creation of optimal activation plans. If "ready" doesn't mean "actually ready", then invalid plans may result --- embracing the systemd way means caring about readiness. Anyway, I don't think there's much point in taking this further here (I must confess that I find the topic as such more interesting than this PR itself, I don't mean to be difficult).

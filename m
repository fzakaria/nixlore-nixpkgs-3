From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Fri, 02 Nov 2018 17:16:45 +0000
Message-ID: <49415.c435449307@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-435449307
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have filed one systemd issue that seems to be at least related: https://github.com/systemd/systemd/issues/10626

I don't think the timer issue explains the full situation, because of the

> 2 out of 7 machines

from the issue description where consul didn't get restarted, only 1 had a systemd timer installed.

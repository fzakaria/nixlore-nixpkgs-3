From: "PkmX" <PkmX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add libchewing, ibus-chewing and ibus module.
Date: Sun, 23 Feb 2014 05:12:31 +0000
Message-ID: <1713.c35824175@nixpkgs.nixlore.dev>
In-Reply-To: <1713@nixpkgs.nixlore.dev>
References: <1713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1713#issuecomment-35824175
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric I'm not sure if there is an easy way to do that. That said I don't have much time to investigate this until next week due to RL issues, so people are welcome to continue on my work if they have any ideas.

@linquize Do you have the `ibus-daemon` running? Also, ibus-chewing is not designed to be run by the user, it should be launched by `ibus-daemon` when the input method is selected.

From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: upgrade to latest release
Date: Sun, 06 Feb 2022 05:40:04 +0000
Message-ID: <78449.c1030756525@nixpkgs.nixlore.dev>
In-Reply-To: <78449@nixpkgs.nixlore.dev>
References: <78449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78449#issuecomment-1030756525
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I logged in to AnkiWeb to troubleshoot an issue with media not appearing on a synced device and was firmly prompted to upgrade to the v2 scheduler, which I accepted. After doing that, syncing with AnkiWeb is refused with the message:
"Your Anki client does not support the new timezone handling yet. Please switch to the legacy handling in the computer version's Preferences screen."

Unfortunately, Anki 2.1.15 doesn't have the option to change the timezone handling, so sync is now broken for me. I guess I could delete and recreate my AnkiWeb account, but since the old scheduler is legacy it's likely a new account would use the v2 scheduler.

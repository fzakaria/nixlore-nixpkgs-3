From: "buonhobo" <buonhobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeconnect: Mounting phone's filesystem relies on `sshfs`
Date: Sat, 17 Jul 2021 16:58:03 +0000
Message-ID: <33442.c881926915@nixpkgs.nixlore.dev>
In-Reply-To: <33442@nixpkgs.nixlore.dev>
References: <33442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33442#issuecomment-881926915
X-GitHub-Login: buonhobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to reopen this issue. Today I tried to use this feature in KDE Connect and it gave me that error (Arch Linux).
I solved by installing sshfs with no issues, but I thought it was supposed to be a dependency now?

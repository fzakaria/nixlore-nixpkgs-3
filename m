From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: add nixos module
Date: Sat, 25 Aug 2018 00:22:15 +0000
Message-ID: <43511.c415913931@nixpkgs.nixlore.dev>
In-Reply-To: <43511@nixpkgs.nixlore.dev>
References: <43511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43511#issuecomment-415913931
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having an issue with this so far. I have created a profile for vlc under ~/.config/firejail which should make everything except the ~/Downloads folder invisible:
`whitelist ~/Downloads`
If I try to browse the file system with vlc I can see everything in the File Open dialog, but if I click on anything outside of ~/Downloads I get an error that it doesn't exist.

So it appears that vlc is properly jailed, but the file open dialog is not...

Any thoughts @peterhoeg ?

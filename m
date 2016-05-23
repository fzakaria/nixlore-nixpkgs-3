From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5 starting slow on unstable
Date: Mon, 23 May 2016 06:36:22 +0000
Message-ID: <15632.c220898059@nixpkgs.nixlore.dev>
In-Reply-To: <15632@nixpkgs.nixlore.dev>
References: <15632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15632#issuecomment-220898059
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I have used KDE5 for about a year and been on unstable. I also tried removing all config files and /var/tmp. /tmp I clear on every boot. Can't see anything particular in my config or in .xsession-errors to see what's causing this. In my case krunner won't open, ctrl+esc (taskmanager) won't open. 

@FRidh do you use KDE5 now? What system is your revision on? I have been rebuilding the system on two computers using KDE5 about every month. On this computer I have 16.09pre82105.7465bcd. On my other computer I have 16.09pre83100.25e3c09.

The issue could be between 25e3c09 and bb73e25?

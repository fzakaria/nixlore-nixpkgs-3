From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Fri, 14 Apr 2017 11:18:41 +0000
Message-ID: <5829.c294137993@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-294137993
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build an ISO with the rsyslog modifications in successfully and boot it.
Though... I'm now having trouble finding the file that rsyslog wrote, haha.

I set an entry in the rsyslog config to send kernel messages to `/var/log/kernel-messages`, I've mounted the install USB back on another machine after attempting to boot, but I'm unable to find the `kernel-messages` file.

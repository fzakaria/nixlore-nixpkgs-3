From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh to nixos guest running in vmware fails on master
Date: Tue, 19 Feb 2019 16:38:50 +0000
Message-ID: <50943.c465210146@nixpkgs.nixlore.dev>
In-Reply-To: <50943@nixpkgs.nixlore.dev>
References: <50943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50943#issuecomment-465210146
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a VMWare issue. I am using the workaround listed in [1] below.

> Adding "IPQoS 0x00" to /etc/ssh/sshd_config


[1] https://bugzilla.redhat.com/show_bug.cgi?id=1624437
[2] https://communities.vmware.com/thread/597244

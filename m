From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: /etc/os-release is too large
Date: Fri, 14 Sep 2018 14:26:40 +0000
Message-ID: <46527.c421375541@nixpkgs.nixlore.dev>
In-Reply-To: <46527@nixpkgs.nixlore.dev>
References: <46527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46527#issuecomment-421375541
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My /var/log/vmware-vmsvc.log file is littered with the same errors as yours, but the vmware service is still running. I'll note I don't have any shared folders.

> systemctl status vmware.service
> vmware.service - VMWare Guest Service
> Active: active (running) since Thu 2018-09-06 12:37:51 EDT; 1 weeks 0 days ago

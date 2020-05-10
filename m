From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh-add doesn't work anymore
Date: Sun, 10 May 2020 16:17:56 +0000
Message-ID: <50455.c626352117@nixpkgs.nixlore.dev>
In-Reply-To: <50455@nixpkgs.nixlore.dev>
References: <50455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50455#issuecomment-626352117
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this issue.
Systemd says it can't find the unit.
```
 ✘ webster@mbp-nixos  ~  systemctl --user list-units ssh-agent.service --all
  UNIT              LOAD      ACTIVE   SUB  DESCRIPTION                                                                                                                                           
● ssh-agent.service not-found inactive dead ssh-agent.service                                                                                                                                     
```

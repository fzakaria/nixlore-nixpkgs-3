From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh-add doesn't work anymore
Date: Fri, 16 Apr 2021 12:16:50 +0000
Message-ID: <50455.c821133686@nixpkgs.nixlore.dev>
In-Reply-To: <50455@nixpkgs.nixlore.dev>
References: <50455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50455#issuecomment-821133686
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but ssh-agent.service is not running

ssh-agent is a systemd user service:

```
systemctl --user list-units ssh-agent.service --all
```

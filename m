From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initialize Hound package / module
Date: Sat, 15 Oct 2016 23:00:26 +0000
Message-ID: <19498.c254016226@nixpkgs.nixlore.dev>
In-Reply-To: <19498@nixpkgs.nixlore.dev>
References: <19498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19498#issuecomment-254016226
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `nixos-rebuild` with

```
Option `services.hound.config' has no description.
```

even for configurations that don't have Hound enabled.

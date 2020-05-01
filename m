From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Fri, 01 May 2020 04:10:52 +0000
Message-ID: <86376.c622238649@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-622238649
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Down to 18 modules to update, looks like something interesting is happening in many of them with 
```
 go: inconsistent vendoring in /build/source:
   github.com/nu7hatch/gouuid@v0.0.0-20131221200532-179d4d0c4d8d: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
```

From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add container-user option for nixos-container run
Date: Thu, 29 Nov 2018 20:23:22 +0000
Message-ID: <51246.c442980103@nixpkgs.nixlore.dev>
In-Reply-To: <51246@nixpkgs.nixlore.dev>
References: <51246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51246#issuecomment-442980103
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This functionality can be accomplished like so under the hood:

```
sudo machinectl shell user@container
```

Which, is already simple enough I suppose, but requires some digging, and I suppose, exposes details behind the abstraction.

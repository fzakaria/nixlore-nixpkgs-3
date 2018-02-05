From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.10 -> 17.40
Date: Mon, 05 Feb 2018 15:57:06 +0000
Message-ID: <33685.c363128115@nixpkgs.nixlore.dev>
In-Reply-To: <33685@nixpkgs.nixlore.dev>
References: <33685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33685#issuecomment-363128115
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndrewMorsillo 

```
Jan 30 17:03:31 nixos sddm-greeter[1023]: QObject::installEventFilter(): Cannot filter events for objects in a different thread.
```

This kind of stuff is very strange.  Could you maybe try using slim instead of sddm?

From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox: add version to package name
Date: Sun, 27 Oct 2019 13:15:34 +0000
Message-ID: <72087.c546693655@nixpkgs.nixlore.dev>
In-Reply-To: <72087@nixpkgs.nixlore.dev>
References: <72087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72087#issuecomment-546693655
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master, we get
```
/nix/store/b7pv3fvyxvlk4wgi1vbwfli5l876b79l-dropbox
```
but with this change we get a more conventional package name:
```
/nix/store/x8c9dp6ibyxs2m869ajc0yd8s8q74885-dropbox-81.4.195
```

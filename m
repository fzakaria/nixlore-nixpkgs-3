From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: gobject-introspection: Support cross
Date: Fri, 22 Oct 2021 01:47:50 +0000
Message-ID: <88222.c949192191@nixpkgs.nixlore.dev>
In-Reply-To: <88222@nixpkgs.nixlore.dev>
References: <88222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88222#issuecomment-949192191
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased in https://github.com/Artturin/nixpkgs/tree/gobject-introspectcross
left the source at the normal gi src


during build it fails with 
```
gobject-introspection> substitute(): ERROR: file '/nix/store/zq92yh2l39qnjmjdn6zmiyav9ai6yb7i-gobject-introspection-hook'does not exist
```

> What's the status on this?
> 
> One of the patches was merged a few months ago.

need this for tests https://gitlab.gnome.org/GNOME/gobject-introspection/-/merge_requests/224

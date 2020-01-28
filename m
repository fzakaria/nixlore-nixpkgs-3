From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] users-groups: add skel support via environment.etc.skel
Date: Tue, 28 Jan 2020 22:42:54 +0000
Message-ID: <78648.c579500932@nixpkgs.nixlore.dev>
In-Reply-To: <78648@nixpkgs.nixlore.dev>
References: <78648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78648#issuecomment-579500932
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recall having to do some funny interesting things without skel in NixOS
* https://github.com/NixOS/nixpkgs/blob/595f3799830691b06b2377a0cc3ac12a905bb077/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix#L28

But I'm not sure how I feel about it being here. I don't see much of managing anything in the users homedir in NixOS. I'm wondering why it was never included in the first place.

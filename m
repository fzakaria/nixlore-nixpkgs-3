From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Tue, 01 Dec 2020 23:40:31 +0000
Message-ID: <85073.c736890954@nixpkgs.nixlore.dev>
In-Reply-To: <85073@nixpkgs.nixlore.dev>
References: <85073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073#issuecomment-736890954
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't really figured out what's going on with things not showing up in the journal (and I don't really know enough about the systemd journal to easily do so), but I'm certain enough that it's not an issue caused by this PR that I feel it should be merged.
The situation isn't worsened, it just isn't improved as much as it should be, which could then be a followup issue.

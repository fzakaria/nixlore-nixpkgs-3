From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: init at 11.5.0
Date: Tue, 13 Nov 2018 14:58:46 +0000
Message-ID: <48911.c438295905@nixpkgs.nixlore.dev>
In-Reply-To: <48911@nixpkgs.nixlore.dev>
References: <48911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48911#issuecomment-438295905
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@selaux thanks a lot for looking into this!

Your build log is more or less the same as the one of @bobvanderlinden, it suddenly aborts during install phase. When you run `journalctl -u nix-daemon.service`, is there anything looking suspicious?

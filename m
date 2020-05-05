From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install steam
Date: Tue, 05 May 2020 09:15:54 +0000
Message-ID: <86892.c623946250@nixpkgs.nixlore.dev>
In-Reply-To: <86892@nixpkgs.nixlore.dev>
References: <86892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86892#issuecomment-623946250
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@simonvpe As #86619 says, it‘s a backport of #86358, which has already been merged into `master`. That means the fix will be included in the next unstable channel bump as well as the next 20-03 channel bump. You can see when the last channel bump happened on [status.nixos.org](https://status.nixos.org) there it also links some more information about when and how channel bumps happen. Sadly there seems to be some problem with the bump script which right now fails for all channels although some of them are ready to be bumped.

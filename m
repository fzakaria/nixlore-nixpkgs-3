From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uid-map gets corrupted by Unicode usernames
Date: Wed, 23 Sep 2020 08:09:57 +0000
Message-ID: <80426.c697206530@nixpkgs.nixlore.dev>
In-Reply-To: <80426@nixpkgs.nixlore.dev>
References: <80426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80426#issuecomment-697206530
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In long-term we should consider using https://systemd.io/USERDB_AND_DESKTOPS/ which is close to the concept of our database and also compatible with the rest of the Linux ecosystem.

From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Sat, 16 Jun 2018 17:13:00 +0000
Message-ID: <42087.c397826651@nixpkgs.nixlore.dev>
In-Reply-To: <42087@nixpkgs.nixlore.dev>
References: <42087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42087#issuecomment-397826651
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your fixes. I think, it is ok to retry the import this way, if we don't want to insert a configurable sleep time or something similar.

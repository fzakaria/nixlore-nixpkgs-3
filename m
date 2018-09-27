From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rspamd: sockets for socketActivation are not always correctly ordered
Date: Thu, 27 Sep 2018 21:55:31 +0000
Message-ID: <47421.c425255688@nixpkgs.nixlore.dev>
In-Reply-To: <47421@nixpkgs.nixlore.dev>
References: <47421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47421#issuecomment-425255688
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/systemd/systemd/blob/master/src/basic/hashmap.h#L359

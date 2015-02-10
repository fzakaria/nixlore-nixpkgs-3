From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpd: directory /var/lib/mpd cannot be created due to permission errors
Date: Tue, 10 Feb 2015 02:53:07 +0000
Message-ID: <6277.c73635678@nixpkgs.nixlore.dev>
In-Reply-To: <6277@nixpkgs.nixlore.dev>
References: <6277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6277#issuecomment-73635678
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed the same issue with `rsnapshot`, it want's to write a logfile `/var/log/rsnapshot` for writing logs, but can't because of permissions.

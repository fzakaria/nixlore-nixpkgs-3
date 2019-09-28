From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: Enable trim by default
Date: Sat, 28 Sep 2019 00:08:27 +0000
Message-ID: <69672.c536131883@nixpkgs.nixlore.dev>
In-Reply-To: <69672@nixpkgs.nixlore.dev>
References: <69672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69672#issuecomment-536131883
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using ZFS trim since it was released, with the only data corruption being on 0.8.0 when combined with encryption. That one was resolved...

Enabling fstrim by default would mean relying on *every* other filesystem to work, however.

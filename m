From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Fri, 31 Aug 2018 16:22:32 +0000
Message-ID: <42269.c417716304@nixpkgs.nixlore.dev>
In-Reply-To: <42269@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#issuecomment-417716304
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Baughn Thanks for fixing this!  I just spent a few hours yesterday trying to figure out why two of the devices in my pool were UNAVAIL ("label is missing or invalid"), even though the disks were clearly there in `/dev/`...

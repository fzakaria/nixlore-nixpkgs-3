From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcron: 3.1.2 -> 3.2.1
Date: Sun, 05 Mar 2017 22:01:36 +0000
Message-ID: <23320.c284266671@nixpkgs.nixlore.dev>
In-Reply-To: <23320@nixpkgs.nixlore.dev>
References: <23320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23320#issuecomment-284266671
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I did; I used build-vm; the first time I seen error in the log by journalctl and then I updated the module, by adding fcron user and I seen no error in the journal and it seemed as fcron was running when I looked at ps -a

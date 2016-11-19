From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot failing since update to linux-4.8 with grsecurity
Date: Sat, 19 Nov 2016 12:18:57 +0000
Message-ID: <20490.c261710714@nixpkgs.nixlore.dev>
In-Reply-To: <20490@nixpkgs.nixlore.dev>
References: <20490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20490#issuecomment-261710714
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module is designed to allow you to easily set your own grsec enabled package set. With the above setup, you're essentially overriding the grsec package set with vanilla. Now, it is supposed to fail if the selected kernel doesn't satisfy the required kernel config, so it looks like that feature doesn't work ...

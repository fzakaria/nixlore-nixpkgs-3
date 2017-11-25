From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [stable/17.09] system-config-printer: fix python path
Date: Sat, 25 Nov 2017 22:29:03 +0000
Message-ID: <32023.c346970446@nixpkgs.nixlore.dev>
In-Reply-To: <32023@nixpkgs.nixlore.dev>
References: <32023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32023#issuecomment-346970446
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! Looking in my log I see:

> INFO:ofborg::outpathdiff: Failed to find After list

indicating it _did_ fail to eval ... now why didn't it note that ... 🤔

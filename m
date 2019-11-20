From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdrop: 2018-11-13 -> 2019-10-04
Date: Wed, 20 Nov 2019 03:47:16 +0000
Message-ID: <72827.c555824595@nixpkgs.nixlore.dev>
In-Reply-To: <72827@nixpkgs.nixlore.dev>
References: <72827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72827#issuecomment-555824595
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@redvers Got it. You can't run it without arguments.

You can run it like this from a terminal where  `<command>` opens some GUI app: `tdrop -a auto_hide && <command> && tdrop -a auto_show`. it'll hide a terminal window, open an app with GUI and when you close the app, it'll show the same terminal window.

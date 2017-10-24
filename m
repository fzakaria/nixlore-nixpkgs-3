From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-httpd: 2.4.28 -> 2.4.29
Date: Tue, 24 Oct 2017 12:17:38 +0000
Message-ID: <30731.c338970586@nixpkgs.nixlore.dev>
In-Reply-To: <30731@nixpkgs.nixlore.dev>
References: <30731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30731#issuecomment-338970586
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd, I'm testing now with sandbox enabled using the appliance linked from https://nixos.org/nixos/download.html.
This is odd as I get different errors running within the nixos image and on travis. The other travis job says [something](https://travis-ci.org/NixOS/nixpkgs/jobs/291657626#L5398-L5403) about a perl compile flag. The local build failed with another perl dependency error:
![virtualbox_nixos 17 09 1812 36a4dc392a x86_64-linux _24_10_2017_08_50_52](https://user-images.githubusercontent.com/472721/31943993-9185fce8-b898-11e7-837a-a8a2e540de0c.png)

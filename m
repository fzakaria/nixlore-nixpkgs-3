From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add missing \n in configuration generator for systemd-boot
Date: Sun, 12 Aug 2018 12:47:09 +0000
Message-ID: <44935.c412340582@nixpkgs.nixlore.dev>
In-Reply-To: <44935@nixpkgs.nixlore.dev>
References: <44935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44935#issuecomment-412340582
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb Notice you also need `boot.loader.systemd-boot.editor = false;`, which is where the actual bug lies!  (Also, please tell me if I can help testing!)

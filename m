From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No Boot Logs
Date: Tue, 24 Sep 2019 02:35:58 +0000
Message-ID: <25820.c534362529@nixpkgs.nixlore.dev>
In-Reply-To: <25820@nixpkgs.nixlore.dev>
References: <25820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25820#issuecomment-534362529
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnramsden you could set `services.journald.extraConfig = "Storage=volatile";` to make journald log to memory, to check if it is related to mounting partition.

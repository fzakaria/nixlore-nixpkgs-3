From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sfepy: init at 2019.2
Date: Fri, 06 Sep 2019 00:06:41 +0000
Message-ID: <67788.c528653665@nixpkgs.nixlore.dev>
In-Reply-To: <67788@nixpkgs.nixlore.dev>
References: <67788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67788#issuecomment-528653665
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. The tests seem to be taking a lot longer than they were previously for me. I wonder if it _would_ be better to blacklist a few of the worst offenders by adding them to the `rm` list.

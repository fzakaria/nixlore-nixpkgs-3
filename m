From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos activation: update-users-groups.pl memory leak
Date: Sun, 20 May 2018 23:23:40 +0000
Message-ID: <40632.c390520818@nixpkgs.nixlore.dev>
In-Reply-To: <40632@nixpkgs.nixlore.dev>
References: <40632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40632#issuecomment-390520818
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future: This may have been caused by a newline in passwordFile.

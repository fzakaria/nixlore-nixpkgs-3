From: "npit" <npit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeconnect: Mounting phone's filesystem relies on `sshfs`
Date: Mon, 06 Sep 2021 23:31:59 +0000
Message-ID: <33442.c913897879@nixpkgs.nixlore.dev>
In-Reply-To: <33442@nixpkgs.nixlore.dev>
References: <33442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33442#issuecomment-913897879
X-GitHub-Login: npit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here. Installing `sshfs` resolves this, and gives you read access to the exposed device filesystem location(s).

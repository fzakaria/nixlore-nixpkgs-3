From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: changes to socket units don't restart
Date: Mon, 06 Jan 2020 13:56:14 +0000
Message-ID: <74899.c571146710@nixpkgs.nixlore.dev>
In-Reply-To: <74899@nixpkgs.nixlore.dev>
References: <74899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74899#issuecomment-571146710
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My PR #33661 explicitly ignored sockets where the unit had `reloadIfChanged = true`

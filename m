From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user is broken
Date: Tue, 15 Jan 2019 12:03:14 +0000
Message-ID: <15653.c454369430@nixpkgs.nixlore.dev>
In-Reply-To: <15653@nixpkgs.nixlore.dev>
References: <15653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15653#issuecomment-454369430
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chrissound what is your / filesystem? How did you restore them? systemd's journalctl, for example, requires facls set up.

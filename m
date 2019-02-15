From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notify-osd cannot send message
Date: Fri, 15 Feb 2019 21:15:18 +0000
Message-ID: <55817.c464202073@nixpkgs.nixlore.dev>
In-Reply-To: <55817@nixpkgs.nixlore.dev>
References: <55817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55817#issuecomment-464202073
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `notify-send` from `libnotify`, I'm fairly certain `notify-osd` is a daemon which handles showing notifications (if I understood the question at least).

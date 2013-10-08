From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi should include MySQL as BuildInput
Date: Tue, 08 Oct 2013 10:47:16 +0000
Message-ID: <1053.c25880073@nixpkgs.nixlore.dev>
In-Reply-To: <1053@nixpkgs.nixlore.dev>
References: <1053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1053#issuecomment-25880073
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error I get is:

> Akonadi: Failed to connect to database: can't connect to local MySQL server through socket '/tmp/mysql.sock' (2)
> QMYSQL: Unable to connect.

If I open up the Configure Server dialogue in Akonadi Console, I get a blank window.

I don't know if it's related, but the KOrganizer Reminder Daemon ('korgac') crashes on start/login as well.

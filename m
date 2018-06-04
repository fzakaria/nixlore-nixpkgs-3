From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update python-dateutil 2.6.1 -> 2.7.3
Date: Mon, 04 Jun 2018 23:54:21 +0000
Message-ID: <41413.c394536422@nixpkgs.nixlore.dev>
In-Reply-To: <41413@nixpkgs.nixlore.dev>
References: <41413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41413#issuecomment-394536422
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this breaks a test in the `vobject` package: https://github.com/eventable/vobject/issues/113, https://github.com/eventable/vobject/issues/112

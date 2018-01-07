From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb galera: init at 25.3.23
Date: Sun, 07 Jan 2018 11:52:49 +0000
Message-ID: <33176.c355817152@nixpkgs.nixlore.dev>
In-Reply-To: <33176@nixpkgs.nixlore.dev>
References: <33176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33176#issuecomment-355817152
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When built from source, MariaDB includes wsrep patch, but does not include Galera (wsrep provider). In order to use Galera, one must build it separately. The process is detailed here: https://mariadb.com/kb/en/library/installating-galera-from-source/
In particular, it is said: "There are binary installation packages available for RPM and  Debian-based distributions, which will pull in all required Galera  dependencies. If these are not available, you will need to build Galera from source, as follows..."

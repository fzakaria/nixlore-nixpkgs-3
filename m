From: "DavidOliver" <DavidOliver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mysql: Import tzdata to MySQL database
Date: Tue, 13 Jun 2023 09:07:48 +0000
Message-ID: <30727.c1588871080@nixpkgs.nixlore.dev>
In-Reply-To: <30727@nixpkgs.nixlore.dev>
References: <30727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30727#issuecomment-1588871080
X-GitHub-Login: DavidOliver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In NixOS, in which `/usr/share/zoneinfo` does not exist:

    mysql_tzinfo_to_sql /etc/zoneinfo | mysql -u root mysql

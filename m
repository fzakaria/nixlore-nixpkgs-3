From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb: duplicating binary files in client and server packages
Date: Fri, 05 Jul 2019 09:59:00 +0000
Message-ID: <63723.c508705111@nixpkgs.nixlore.dev>
In-Reply-To: <63723@nixpkgs.nixlore.dev>
References: <63723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63723#issuecomment-508705111
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I change the build of MariaDB, so that one package includes files for both server and client, and the other package only includes client files?

> Can you check to see if the project cmake allows you to configure a different install PREFIX for the client/server?

I don't know how to configure this

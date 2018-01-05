From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb galera: init at 25.3.23
Date: Fri, 05 Jan 2018 15:41:21 +0000
Message-ID: <33176.c355585398@nixpkgs.nixlore.dev>
In-Reply-To: <33176@nixpkgs.nixlore.dev>
References: <33176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33176#issuecomment-355585398
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not apply to source code. For work it is required to add a plug-in libgalera_smm.so in a config -
 wsrep_provider=${pkgs.mariadb.galera}/lib/galera/libgalera_smm.so

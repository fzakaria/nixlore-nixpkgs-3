From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jemalloc: add option disable-initial-exec-tls
Date: Sun, 02 Dec 2018 10:35:40 +0000
Message-ID: <51376.c443497383@nixpkgs.nixlore.dev>
In-Reply-To: <51376@nixpkgs.nixlore.dev>
References: <51376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51376#issuecomment-443497383
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thats?
  mariadb = callPackage ../servers/sql/mariadb {
    jemalloc = jemalloc.override({disableInitExecTls = true;});
  };

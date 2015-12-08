From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document OpenJDK bootstrapping process
Date: Tue, 08 Dec 2015 10:33:20 +0000
Message-ID: <11545.c162843193@nixpkgs.nixlore.dev>
In-Reply-To: <11545@nixpkgs.nixlore.dev>
References: <11545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11545#issuecomment-162843193
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I did it originally was start with the jdk6 binary we had in nixpkgs at the time, use it to build openjdk7, and then trim down the result of that as much as possible without removing the ability of that version to build itself. Can't the binary of openjdk7 build openjdk8?

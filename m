From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing service doesn't work with default settings
Date: Wed, 30 Mar 2016 23:35:47 +0000
Message-ID: <14304.c203684851@nixpkgs.nixlore.dev>
In-Reply-To: <14304@nixpkgs.nixlore.dev>
References: <14304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14304#issuecomment-203684851
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this service, a static id is probably the way to go; most of the time you can just omit it and have the system dynamically allocate an id on activation.

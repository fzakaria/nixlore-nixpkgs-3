From: "alexbakker" <alexbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Various software refuses to bind to it's listenaddress
Date: Mon, 14 Oct 2019 11:57:59 +0000
Message-ID: <71106.c541634285@nixpkgs.nixlore.dev>
In-Reply-To: <71106@nixpkgs.nixlore.dev>
References: <71106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71106#issuecomment-541634285
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the loopback interface has lost its configuration as it doesn't have any addresses. This sounds like the same issue as I reported [here](https://github.com/NixOS/nixpkgs/issues/18962#issuecomment-541437098).

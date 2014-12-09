From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Postgresql: multiple instances, OpenSSL, flexible configuration
Date: Tue, 09 Dec 2014 12:59:17 +0000
Message-ID: <5271.c66278721@nixpkgs.nixlore.dev>
In-Reply-To: <5271@nixpkgs.nixlore.dev>
References: <5271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5271#issuecomment-66278721
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In addition, I'd like to suggest an helper function e.g. `multipleInstances = serviceOpts: ....` Many services like pgsql can benefit from this and have a consistent interface for all other services for free.

We need more services to design `multipleInstances`.

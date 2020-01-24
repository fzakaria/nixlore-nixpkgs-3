From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.fluidasserts: 20.1.28253 -> 20.1.33141
Date: Fri, 24 Jan 2020 09:46:41 +0000
Message-ID: <78401.c578060851@nixpkgs.nixlore.dev>
In-Reply-To: <78401@nixpkgs.nixlore.dev>
References: <78401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78401#issuecomment-578060851
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cool! just found the way to add tests for the mock servers! will do that in another PR though

If it's a series of services (E.g. nextcloud + redis + postgres), generally these tests are written as nixos tests, which allow for simulation of many machines talking to each other.

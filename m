From: "philip-wernersbach" <philip-wernersbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Wed, 28 Dec 2016 22:47:15 +0000
Message-ID: <21416.c269553672@nixpkgs.nixlore.dev>
In-Reply-To: <21416@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#issuecomment-269553672
X-GitHub-Login: philip-wernersbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't place additional restrictions on containers, outside of what Mesos does itself. We should always be able to run the same containers on a NixOS Mesos as on a Mesosphere Mesos, etc. I agree that forcing the container shell to `/bin/sh` is bad.

From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesos: 1.1.1 -> 1.4.0
Date: Sun, 24 Sep 2017 13:15:11 +0000
Message-ID: <29515.c331709385@nixpkgs.nixlore.dev>
In-Reply-To: <29515@nixpkgs.nixlore.dev>
References: <29515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29515#issuecomment-331709385
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tried running the NixOS test, which failed.. I fixed the python handling in there, which makes it run further but fails with an error we had earlier (https://github.com/NixOS/nixpkgs/pull/19064)

I have no other way to test this..

From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.entrypoints: fix python2 build
Date: Tue, 30 Oct 2018 13:53:23 +0000
Message-ID: <49458.c434309341@nixpkgs.nixlore.dev>
In-Reply-To: <49458@nixpkgs.nixlore.dev>
References: <49458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49458#issuecomment-434309341
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't target python-unstable because of a large rebuild but because the issue was introduced in python-unstable (by the pytest upgrade, current head of python-unstable).

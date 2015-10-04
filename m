From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make virtualisation.docker.storageDriver optional
Date: Sun, 04 Oct 2015 11:14:55 +0000
Message-ID: <10100.c145337133@nixpkgs.nixlore.dev>
In-Reply-To: <10100@nixpkgs.nixlore.dev>
References: <10100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10100#issuecomment-145337133
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't forget that, without the assert, users get an ugly traceback when they switch on services.docker.enable = true.

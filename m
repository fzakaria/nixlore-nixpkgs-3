From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd module: don't setup vconsoles if we are in a container
Date: Wed, 10 Feb 2016 10:32:49 +0000
Message-ID: <12909.c182301936@nixpkgs.nixlore.dev>
In-Reply-To: <12909@nixpkgs.nixlore.dev>
References: <12909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12909#issuecomment-182301936
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to set `systemd-vconsole-setup.enable = setVconsole`.

EDIT: I have an idea about this, please don't merge yet...

From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus/alertmanager: use DynamicUser instead of nobody
Date: Wed, 10 Apr 2019 16:25:21 +0000
Message-ID: <59270.c481762235@nixpkgs.nixlore.dev>
In-Reply-To: <59270@nixpkgs.nixlore.dev>
References: <59270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59270#issuecomment-481762235
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or we could just keep the user and group options. 

IIUC the `User` and `Group` systemd options become unnecessary when using `DynamicUser`.

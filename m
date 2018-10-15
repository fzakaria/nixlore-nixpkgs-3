From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: expose StreamLocalBindUnlink sshd config option
Date: Mon, 15 Oct 2018 11:28:23 +0000
Message-ID: <48447.c429814286@nixpkgs.nixlore.dev>
In-Reply-To: <48447@nixpkgs.nixlore.dev>
References: <48447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48447#issuecomment-429814286
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While this could otherwise be manually enabled by users using config.services.openssh.extraConfig, having high-utility functionality that depends on this flag being set to a non-default value argues in favor of exposing it directly.

There are reasons for not always directly exposing all options. Exposing all options adds code bloat, takes maintenance, and will typically lag the options provided by the tool. Of course, adding them does allow for (additional) validation.

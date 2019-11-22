From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libinput: apply options to all device types
Date: Fri, 22 Nov 2019 20:50:55 +0000
Message-ID: <72774.c557689335@nixpkgs.nixlore.dev>
In-Reply-To: <72774@nixpkgs.nixlore.dev>
References: <72774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72774#issuecomment-557689335
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks touchpads by stopping the libinput driver from being associated with them. cc @7c6f434c

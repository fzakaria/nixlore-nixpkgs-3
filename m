From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Tue, 31 Mar 2020 19:03:14 +0000
Message-ID: <82920.c606814217@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-606814217
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus would it normally make sense to run 2 jabber servers? maybe you just change the port in your configuration.

Do you get a helpful error/warning message from nixos-rebuild when two services are configured on the same port? Or would that be a possible improvement here?

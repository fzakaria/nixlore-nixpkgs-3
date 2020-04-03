From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Fri, 03 Apr 2020 18:05:15 +0000
Message-ID: <82920.c608583599@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-608583599
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@betaboon You'll want `services.jitsi-meet.config.hosts.anonymousdomain` rather than `services.jitsi-meet.config.hosts.anonymous`. That proper option is required for others to join the meeting without entering a password. Otherwise, that configuration works for me as well.

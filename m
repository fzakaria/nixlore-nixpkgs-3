From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: correct trusted_third_party_id_servers default
Date: Sun, 21 Apr 2019 00:41:17 +0000
Message-ID: <59880.c485206195@nixpkgs.nixlore.dev>
In-Reply-To: <59880@nixpkgs.nixlore.dev>
References: <59880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59880#issuecomment-485206195
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! Merged, as it is an improvement over current status.

@pacien I kind of agree with you that I don't want my server phoning home either, but I think currently nixpkgs mostly errs on the side of sticking close to upstream default configuration, as embodied by nginx's `recommended*Settings` for instance.

Now, if you open an RFC to change this state of affairs for a defined number of cases (said RFC should, I think, say when it's acceptable to diverge from upstream defaults -- insecurity, telemetry, lack of privacy, default config improvements, etc…), I'll likely support you in this endeavor :)

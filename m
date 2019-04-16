From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.7.12 -> 3.7.14
Date: Tue, 16 Apr 2019 20:24:24 +0000
Message-ID: <59690.c483829428@nixpkgs.nixlore.dev>
In-Reply-To: <59690@nixpkgs.nixlore.dev>
References: <59690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59690#issuecomment-483829428
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch: Well, I didn't look into the code, but my *guess* was that the UTF-8 related warnings are from an escript during the build, so it shouldn't be critical and the rabbitmqctl warnings could be related to a missing code path reference and should *in theory* not be an issue in production.

Did you run the NixOS VM test?

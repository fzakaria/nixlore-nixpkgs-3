From: "mlieberman85" <mlieberman85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluent-kafka: init at 0.9.4
Date: Thu, 18 May 2017 21:31:32 +0000
Message-ID: <25879.c302547507@nixpkgs.nixlore.dev>
In-Reply-To: <25879@nixpkgs.nixlore.dev>
References: <25879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25879#issuecomment-302547507
X-GitHub-Login: mlieberman85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's actually the right avro package I need already in nixpkgs. Got the tests to find the avro package, but I'm now running into an issue where it can't find verifiable_client.

verifiable_client is a module included in the tests folder of the python source of this package. Any tips to get nix to see it?

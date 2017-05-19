From: "mlieberman85" <mlieberman85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluent-kafka: init at 0.9.4
Date: Fri, 19 May 2017 19:47:06 +0000
Message-ID: <25879.c302794980@nixpkgs.nixlore.dev>
In-Reply-To: <25879@nixpkgs.nixlore.dev>
References: <25879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25879#issuecomment-302794980
X-GitHub-Login: mlieberman85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh @copumpkin I updated my PR. Turns out the tests were failing because of some missing packages, but even after installing them they still fail because of issues with their tests (for python 3) in that release.

I fixed the imports to get it working with avro support and with python3.

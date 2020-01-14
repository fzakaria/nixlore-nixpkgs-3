From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.cockroachdb: port to python
Date: Tue, 14 Jan 2020 07:21:05 +0000
Message-ID: <73934.c574039224@nixpkgs.nixlore.dev>
In-Reply-To: <73934@nixpkgs.nixlore.dev>
References: <73934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73934#issuecomment-574039224
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get it to work, and don't really know why it's failing either. It seems to have worked with the perl test, there seems to be a subtle difference with passing parameters, or I'm using it wrongly.

I experimented with some ntp-server-based setups locally, but it seems ntpd really doesn't want to be stratum 0 either ;-)

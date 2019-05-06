From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: fix build by forcing protobuf 3.6
Date: Mon, 06 May 2019 18:29:13 +0000
Message-ID: <60188.c489725346@nixpkgs.nixlore.dev>
In-Reply-To: <60188@nixpkgs.nixlore.dev>
References: <60188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60188#issuecomment-489725346
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was building fine with `protobuf3_6` too. It would bring less friction later when we want to clean oldest versions of protobuf to pin this to 3.6.

The real solution would be an upgrade of Mesos (and Marathon and Spark) but that is a lot more work >__<

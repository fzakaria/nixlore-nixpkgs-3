From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Mon, 26 Feb 2018 06:50:05 +0000
Message-ID: <34265.c368406318@nixpkgs.nixlore.dev>
In-Reply-To: <34265@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#issuecomment-368406318
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we're at it, can we use ```erlang_nox``` instead of regular ```erlang``` by default when building rabbitmq? We've been using that for the last 6 months or so without any problems.

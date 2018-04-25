From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Wed, 25 Apr 2018 14:34:51 +0000
Message-ID: <34265.c384309371@nixpkgs.nixlore.dev>
In-Reply-To: <34265@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#issuecomment-384309371
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The deprecation for the `3.6` series is coming nearer ([May 1st](https://groups.google.com/forum/#!msg/rabbitmq-users/kXkI-f3pgEw/UFowJIK4BQAJ)), so we should get this into `nixpkgs`.

We should still keep `3.6` around (though with a deprecation warning) and remove it with the next release (`18.09`).

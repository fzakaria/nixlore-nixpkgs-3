From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-sensor-proxy: init at 2.2 and nixos module
Date: Wed, 15 Feb 2017 10:03:38 +0000
Message-ID: <17303.c279968201@nixpkgs.nixlore.dev>
In-Reply-To: <17303@nixpkgs.nixlore.dev>
References: <17303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17303#issuecomment-279968201
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92, it does work now. It probably always worked, but there is a kernel bug (supposedly fixed in 4.10) that makes the events only happen after suspend/resume.

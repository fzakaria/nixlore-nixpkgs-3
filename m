From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pokerth: init at 1.1.1
Date: Sat, 05 Dec 2015 17:05:59 +0000
Message-ID: <11482.c162223832@nixpkgs.nixlore.dev>
In-Reply-To: <11482@nixpkgs.nixlore.dev>
References: <11482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11482#issuecomment-162223832
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer I think you need to pass the `LIB_DIRS` option to `qmake` with the path to Boost.

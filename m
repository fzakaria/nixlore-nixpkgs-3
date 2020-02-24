From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 1.2.1 -> 2.0.0
Date: Mon, 24 Feb 2020 06:54:53 +0000
Message-ID: <76851.c590188421@nixpkgs.nixlore.dev>
In-Reply-To: <76851@nixpkgs.nixlore.dev>
References: <76851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76851#issuecomment-590188421
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After bisect e80a85a0579ed226698d34f6388dc1cf9e7924bb seems to break bazel 1.2.1, 748c42b4f333b59a6c316e47f646ce5bfefcf90b is the last commit I can build bazel 1.2.1 on maybe we should open a separate tracking issue?

From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simgrid: 3.21 -> 3.22.2
Date: Wed, 15 May 2019 16:36:24 +0000
Message-ID: <61462.c492729617@nixpkgs.nixlore.dev>
In-Reply-To: <61462@nixpkgs.nixlore.dev>
References: <61462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61462#issuecomment-492729617
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpoquet Do you know if python bindings are working in the current version? When I built this locally I see `-- Python libs not found. Turn pybind11 off.` but I notice that `python3` is included in the `nativeBuildInputs`.

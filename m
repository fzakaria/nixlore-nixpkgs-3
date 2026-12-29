From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torch-mlir: init at 0-unstable-2026-12-28
Date: Tue, 29 Dec 2026 16:17:15 +0000
Message-ID: <608658.c8191917043@nixpkgs.nixlore.dev>
In-Reply-To: <608658@nixpkgs.nixlore.dev>
References: <608658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608658#issuecomment-8191917043
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229161715.FwuDvIiY9ZKXU_wBZwiHSVDPezkyTQdAO1AiAgsvbt8@z>

is this intended to be used as a cli tool, or as a python module? If the latter perhaps it should go in `python3Packages` so it gets built for both python versions

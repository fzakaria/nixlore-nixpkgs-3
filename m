From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS: `python38` beta build failed
Date: Mon, 05 Aug 2019 12:53:49 +0000
Message-ID: <65927.c518222050@nixpkgs.nixlore.dev>
In-Reply-To: <65927@nixpkgs.nixlore.dev>
References: <65927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65927#issuecomment-518222050
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use the attribute name (`-A`) when using `nix-env`, so `nix-env -iA python3`. This attribute corresponds to Python 3.7 and that one should build this fine. Now, you got instead the Python 3.8 beta build. While it ideally would build on OSX it does not currently.

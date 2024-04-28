From: "414owen" <414owen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Sun, 28 Apr 2024 11:53:51 +0000
Message-ID: <67576.c2081448429@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2081448429
X-GitHub-Login: 414owen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated @jtojnar's derivation to 2.99.18, and packaged the missing image format libraries (libilbm + libiff) @9p4 mentioned.

I've created a PR to @jtojnar's branch [here](https://github.com/jtojnar/nixpkgs/pull/2)

Gimp starts up fine. Tests are currently disabled in the derivation because of a missing icon error.

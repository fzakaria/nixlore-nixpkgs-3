From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression in clang 8 package with regards to -cc1as parameters
Date: Tue, 14 May 2019 18:38:11 +0000
Message-ID: <61501.c492358511@nixpkgs.nixlore.dev>
In-Reply-To: <61501@nixpkgs.nixlore.dev>
References: <61501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61501#issuecomment-492358511
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know the last good commit? It's possible some of the Clang cross compilation changes effect this, but I didn't think they touched clang-unwrapped at all.

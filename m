From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Sun, 16 Sep 2018 19:38:28 +0000
Message-ID: <43833.c421819682@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-421819682
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericson2314 Maybe we should just put c72c8655600c297528c5a1d8e1a19dbbc5d6ecbd into master for now? That avoids @copumpkin's issue IIUC. I originally avoided doing it because I wanted to add some "enforcement" for incorrect uses of nativeBuildInputs & buildInputs (#46476) but it may be too soon for that (and adding bash everywhere seems like a bad idea).

From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow build is broken on master
Date: Thu, 07 Nov 2019 09:08:10 +0000
Message-ID: <71578.c550989233@nixpkgs.nixlore.dev>
In-Reply-To: <71578@nixpkgs.nixlore.dev>
References: <71578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71578#issuecomment-550989233
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure that there is something wrong with the opengl-driver runpath (for libcuda): https://github.com/NixOS/nixpkgs/commit/1c429acbffc650d960ec64014e9af92c8f2577f3#diff-02b80aedf2ac4a1f97ca849034b2e240
Couldn't really find it in any of the outputs of `readelf -d`

From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom is broken after update (channel 18.09 AND unstable)
Date: Tue, 18 Dec 2018 21:58:17 +0000
Message-ID: <52498.c448386118@nixpkgs.nixlore.dev>
In-Reply-To: <52498@nixpkgs.nixlore.dev>
References: <52498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52498#issuecomment-448386118
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

solved one issue - deleting files from ~/.cache/*qml* and ~/.cache/zoom* helped.

now it's unhappy about SSL certificate validation for "Go Daddy Root Certificate Authority - G2"

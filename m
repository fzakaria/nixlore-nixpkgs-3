From: "alebon" <alebon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP Module Rdkafka
Date: Sat, 02 May 2020 09:53:12 +0000
Message-ID: <86463.c622928192@nixpkgs.nixlore.dev>
In-Reply-To: <86463@nixpkgs.nixlore.dev>
References: <86463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86463#issuecomment-622928192
X-GitHub-Login: alebon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that with the fix rdkafka for PHP is built and installed properly. :)

Maybe a side-note: apcu_bc extension seems to be installed as apc.so but linked as apcu_bc.so, which leads to warnings. I had to point to apc.so by adding an entry to the custom ini configuration. (Should I create a new issue for this?)

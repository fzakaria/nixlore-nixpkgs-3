From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsidplayfp: init at 1.8.6
Date: Sat, 06 Aug 2016 00:13:59 +0000
Message-ID: <17542.c237993427@nixpkgs.nixlore.dev>
In-Reply-To: <17542@nixpkgs.nixlore.dev>
References: <17542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17542#issuecomment-237993427
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was 198 graphviz dot files so I just didn't want to process those for such an obscure library... But ok; I moved the resulting 7.7MB docs to their own output and enabled the docs by default.

Edit: Also just pushed the audacious update with a _libsidplayfp.out_ buildInput.

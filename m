From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.9.4 -> 0.9.6
Date: Sat, 06 Oct 2018 17:54:43 +0000
Message-ID: <47609.c427593837@nixpkgs.nixlore.dev>
In-Reply-To: <47609@nixpkgs.nixlore.dev>
References: <47609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47609#issuecomment-427593837
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some reports (https://github.com/golang/go/issues/23613, https://github.com/cloudfoundry/garden/issues/52) with the same error online, but with a quick look I couldn't find a solution. Probably either ofborg is under load and go can't handle it somehow or go has an issue with the sandbox. Since I don't know much about go I can't tell. Since it *probably* is not an issue with the package itself, I'll merge for now. I hope that won't break anything for anyone. It'll be interesting to see if hydra succeeds.

From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium update on NixOS 17.09 breaks Ctrl-C (copy)
Date: Fri, 27 Apr 2018 07:50:53 +0000
Message-ID: <37314.c384893902@nixpkgs.nixlore.dev>
In-Reply-To: <37314@nixpkgs.nixlore.dev>
References: <37314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37314#issuecomment-384893902
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use any clipboardmanager (that I'm aware of), and I was affected.

Anyway, this should be fixed now that 152a6d0c02b777c1ade54ba8e270ff8bdfd577d0 ("chromium: build with gcc7") is in the NixOS 17.09 channel.

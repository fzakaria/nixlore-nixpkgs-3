From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow boot after "openssl: 1.0.1t -> 1.0.1u, 1.0.2h -> 1.0.2i, 1.1.0 -> 1.1.0a"
Date: Thu, 29 Sep 2016 16:30:17 +0000
Message-ID: <18939.c250519690@nixpkgs.nixlore.dev>
In-Reply-To: <18939@nixpkgs.nixlore.dev>
References: <18939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18939#issuecomment-250519690
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was fixed by 58c9032106c35f7da7040041c70cb2c8b0bc0734 ("linux: 4.4.20 -> 4.4.22").

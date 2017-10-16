From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS testing framework does not log stdout
Date: Mon, 16 Oct 2017 18:40:10 +0000
Message-ID: <30478.c336989445@nixpkgs.nixlore.dev>
In-Reply-To: <30478@nixpkgs.nixlore.dev>
References: <30478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30478#issuecomment-336989445
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to use a "tee"? (So stdout would be logged but still available to the caller.)

Or to put it differently, why is stderr logged? The caller might want to capture stderr too?

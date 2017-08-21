From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where is the Cups Log FIle?
Date: Mon, 21 Aug 2017 14:36:26 +0000
Message-ID: <28440.c323759308@nixpkgs.nixlore.dev>
In-Reply-To: <28440@nixpkgs.nixlore.dev>
References: <28440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28440#issuecomment-323759308
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think cups logs to the journal. Try 'journalctl -b ... | grep cups' or something.

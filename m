From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Fri, 20 Mar 2020 10:18:35 +0000
Message-ID: <77383.c601625095@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#issuecomment-601625095
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, we do have a VM test where a web browser is launched, then some keystrokes are sent to click the desired element, then OCR verifies if the expected text is on the screen. WebDriver would be indeed better in this case, but probably doesn't have an example to start with.

That sounds quite brittle. I would prefer a simpler test.

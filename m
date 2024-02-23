From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clarify nixos-test screenshot name.
Date: Fri, 23 Feb 2024 23:43:13 +0000
Message-ID: <71123.c1962141433@nixpkgs.nixlore.dev>
In-Reply-To: <71123@nixpkgs.nixlore.dev>
References: <71123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71123#issuecomment-1962141433
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very belatedly: Thanks for spotting this issue, and offering a patch!

Is documenting this as a limitation really the right approach? If I understand correctly, what's happening is that the screenshot filename is being interpreted by the shell as two words, or something along those lines. Surely this is fixable by adding quotes somewhere?

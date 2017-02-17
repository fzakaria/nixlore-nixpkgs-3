From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Touchpad is affected after suspend
Date: Fri, 17 Feb 2017 08:48:06 +0000
Message-ID: <22894.c280590810@nixpkgs.nixlore.dev>
In-Reply-To: <22894@nixpkgs.nixlore.dev>
References: <22894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22894#issuecomment-280590810
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Setting it to true solved my problem. And now I understand the meaning of this option. But I don't think it is really clear what it does from just reading the description and that's why I hadn't touched it in the first place.
Still the different behavior before and after suspend when no option is set might still be an issue worth investigating so I'll leave it to someone else to close this issue.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard layout defaults to QWERTY in display managers
Date: Fri, 06 Apr 2018 13:02:32 +0000
Message-ID: <38481.c379246357@nixpkgs.nixlore.dev>
In-Reply-To: <38481@nixpkgs.nixlore.dev>
References: <38481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38481#issuecomment-379246357
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `localectl status` detects the language correctly, it should work. Unless the DM stored the previous configuration somewhere but I do not see why they would do that. GNOME session stores it in GSettings but not GDM AFAIK.

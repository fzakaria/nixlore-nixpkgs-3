From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bloop: 1.2.5 -> 1.3.2
Date: Sun, 09 Jun 2019 08:02:37 +0000
Message-ID: <62812.c500193729@nixpkgs.nixlore.dev>
In-Reply-To: <62812@nixpkgs.nixlore.dev>
References: <62812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62812#issuecomment-500193729
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for testing this ! Yes you're perfectly right. As I did not change the sha256, it used the value in my cache so it worked for me, but of course not for you.

It should be fixed.

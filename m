From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: fix library path
Date: Mon, 02 Jan 2017 12:33:29 +0000
Message-ID: <21514.c269966841@nixpkgs.nixlore.dev>
In-Reply-To: <21514@nixpkgs.nixlore.dev>
References: <21514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21514#issuecomment-269966841
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side note, I don't think we should fix `file` warnings case by case (it should be fixed everywhere which is not happening or left as is since it's harmless), but that's just my IMHO. Let's merge, thanks!

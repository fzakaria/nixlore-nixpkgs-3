From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen tearing with DRI3 enabled on Intel
Date: Thu, 04 Jun 2020 07:01:05 +0000
Message-ID: <19231.c638645753@nixpkgs.nixlore.dev>
In-Reply-To: <19231@nixpkgs.nixlore.dev>
References: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231#issuecomment-638645753
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you still having tearing issues? I haven't used the intel igpu in a long while.

If tearing is still an issue we could mention enabling tearfree and ~compton~ picom in the NixOS manual, but forcing DRI2 in 2020 doesn't look like a good idea.

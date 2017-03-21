From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-wrapper: Don't remove the old paths yet as that can create migration pain
Date: Tue, 21 Mar 2017 12:35:30 +0000
Message-ID: <23641.c288065101@nixpkgs.nixlore.dev>
In-Reply-To: <23641@nixpkgs.nixlore.dev>
References: <23641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23641#issuecomment-288065101
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin, @abbradar's suggestion is good but I haven't taken the time to think it through and the safest option (to me) is to not remove anything across this specific upgrade boundary, so that we reduce possible mistakes, since we don't have any really good automated tests for this.

If you disagree with that, I'm open to guidance on what would be the preferred integration path.

I will create an issue ticket when you merge this if there aren't additional changes requested.

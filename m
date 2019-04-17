From: "DanielFabian" <DanielFabian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsh: 1.4.13 -> 1.5.0
Date: Wed, 17 Apr 2019 20:58:17 +0000
Message-ID: <59430.c484258829@nixpkgs.nixlore.dev>
In-Reply-To: <59430@nixpkgs.nixlore.dev>
References: <59430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59430#issuecomment-484258829
X-GitHub-Login: DanielFabian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill If you look at line 24, there `version` is used. So If I don't change the hash code for it, that's weird. It turns out in the previous update of this file, that wasn't done, even though `version` was changed... not quite sure why it worked with the previous hash.

At any rate, when I changed `version` and it's used to fetch from github, changing the hash felt like the right thing to do... Or am I missing something?

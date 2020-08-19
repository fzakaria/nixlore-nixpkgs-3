From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `guestmount` fails with missing 'suitable libguestfs supermin'
Date: Wed, 19 Aug 2020 01:31:06 +0000
Message-ID: <37540.c675800010@nixpkgs.nixlore.dev>
In-Reply-To: <37540@nixpkgs.nixlore.dev>
References: <37540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37540#issuecomment-675800010
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference: Currently (since ecb90aedecbd3f802908f2b6742efbc32413fd20) you have to use the package `libguestfs-with-appliance` if this error occurs.

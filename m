From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-cli: enable dbus functionality
Date: Tue, 05 Nov 2019 13:31:23 +0000
Message-ID: <72829.r311732532@nixpkgs.nixlore.dev>
In-Reply-To: <72829@nixpkgs.nixlore.dev>
References: <72829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72829#pullrequestreview-311732532
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This all looks fine and I confirmed that it works, at least after I set `DBUS_SESSION_BUS_ADDRESS` (not present in my SSH session).

Since you're using and maintaining this more than I am, would you also like to add yourself or a co-author as a maintainer?

Reviewed-by: ivan <ivan@users.noreply.github.com>

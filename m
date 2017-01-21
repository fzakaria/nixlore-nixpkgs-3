From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: 1.5.3 -> 2.0.0
Date: Sat, 21 Jan 2017 14:02:57 +0000
Message-ID: <22003.c274263544@nixpkgs.nixlore.dev>
In-Reply-To: <22003@nixpkgs.nixlore.dev>
References: <22003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22003#issuecomment-274263544
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check http://matplotlib.org/2.0.0/api/api_changes.html
Some backends have been removed, others deprecated. I suppose we don't need Cocoa anymore.

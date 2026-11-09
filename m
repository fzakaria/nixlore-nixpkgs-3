From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.logfire: 4.41.0 -> 5.6.0
Date: Mon, 09 Nov 2026 12:57:17 +0000
Message-ID: <585287.c6740613184@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287#issuecomment-6740613184
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109125717.IMeoK8IF8WBpsjDxERnOHDVtgvjmAKWidPgBfvOocL8@z>

Some of the other failures are fallout of the new rust build that links against system libs like `oniguruma`.

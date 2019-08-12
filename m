From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: wrap manually
Date: Mon, 12 Aug 2019 04:10:14 +0000
Message-ID: <66483.c520294060@nixpkgs.nixlore.dev>
In-Reply-To: <66483@nixpkgs.nixlore.dev>
References: <66483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66483#issuecomment-520294060
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a lot of wrapped programs, it displays correctly. I just wonder if the mechanism is something like __file__ in python where it doesn't reference $0

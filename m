From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] restya-board: further fix for functionality
Date: Wed, 25 Dec 2019 06:25:52 +0000
Message-ID: <76315.c568848252@nixpkgs.nixlore.dev>
In-Reply-To: <76315@nixpkgs.nixlore.dev>
References: <76315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76315#issuecomment-568848252
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Using simple `cat` does not yieald any strange newline characters.
Additionally I found this hard dependency on a local postgresql database, which I loosened up.

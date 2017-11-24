From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thespian: Python library init at 3.8.3
Date: Fri, 24 Nov 2017 06:49:09 +0000
Message-ID: <31923.c346754627@nixpkgs.nixlore.dev>
In-Reply-To: <31923@nixpkgs.nixlore.dev>
References: <31923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31923#issuecomment-346754627
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally a limited amount of testing is done to determine the package is functioning. The absolute minimum would be checking imports, although typically we do not take the effort to implement this, and just have tests disabled.

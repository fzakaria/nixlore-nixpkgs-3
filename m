From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmime: 3.0.1 -> 3.0.5
Date: Sun, 10 Dec 2017 09:09:38 +0000
Message-ID: <32520.c350534758@nixpkgs.nixlore.dev>
In-Reply-To: <32520@nixpkgs.nixlore.dev>
References: <32520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32520#issuecomment-350534758
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

notmuch 0.25.3 tests do not pass with this version of gmime, so I have reverted it back to 3.0.1 in b6bf8db29fbb34f9eb582325fb33f854baa7e857.

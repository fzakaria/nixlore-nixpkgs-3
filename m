From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `stdenv.isStatic` to check whether we're creating a static build?
Date: Sun, 29 Mar 2020 10:03:17 +0000
Message-ID: <83664.c605612529@nixpkgs.nixlore.dev>
In-Reply-To: <83664@nixpkgs.nixlore.dev>
References: <83664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83664#issuecomment-605612529
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This gets messy in certain cases, such as Python that references itself.

Turns out it's not actually an issue.

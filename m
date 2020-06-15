From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: reduce closure sizes by not installing tests
Date: Mon, 15 Jun 2020 16:52:53 +0000
Message-ID: <12379.c644250514@nixpkgs.nixlore.dev>
In-Reply-To: <12379@nixpkgs.nixlore.dev>
References: <12379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12379#issuecomment-644250514
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hook for removing tests was introduced in 3973a3c79c255db358a82f1ffc88dc2cda0f03d6. It's very simple though but handles many cases.

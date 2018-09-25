From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numpy, scipy: Fix some nativeBuildInputs
Date: Tue, 25 Sep 2018 18:07:38 +0000
Message-ID: <47355.r158674118@nixpkgs.nixlore.dev>
In-Reply-To: <47355@nixpkgs.nixlore.dev>
References: <47355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47355#pullrequestreview-158674118
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, something else. This will break the concept of `checkInputs`. We should think of a long-term solution to that.

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpmyroom: init at 11.1.0.0508
Date: Sun, 01 Sep 2019 03:43:21 +0000
Message-ID: <63125.r282326643@nixpkgs.nixlore.dev>
In-Reply-To: <63125@nixpkgs.nixlore.dev>
References: <63125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63125#pullrequestreview-282326643
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The `substituteInPlace`, `wrapProgram`, and `ln` calls really belong in `postFixup`.
Is this a qt app needing a qt wrapper?

From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rfc6555: init at 0.0.0
Date: Sat, 07 Sep 2019 20:16:41 +0000
Message-ID: <67936.c529143627@nixpkgs.nixlore.dev>
In-Reply-To: <67936@nixpkgs.nixlore.dev>
References: <67936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67936#issuecomment-529143627
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if the disabled tests are holding this PR back, but in case it helps, here is a commit that more selectively disables tests by using a pre-existing decorator: https://github.com/d-goldin/nixpkgs/commit/f796e1e732fc3046af973ea726f7466cf881a727

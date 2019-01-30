From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.just-start: init at 2018-10-25
Date: Wed, 30 Jan 2019 07:40:21 +0000
Message-ID: <54907.r197936408@nixpkgs.nixlore.dev>
In-Reply-To: <54907@nixpkgs.nixlore.dev>
References: <54907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54907#pullrequestreview-197936408
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/samuelcolvin/pydantic/blob/v0.18.2/setup.py#L52, a `disabled = !isPy3k` is missing.

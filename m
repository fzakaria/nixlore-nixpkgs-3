From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.2.3 -> 0.2.4
Date: Thu, 14 Nov 2019 14:12:56 +0000
Message-ID: <72212.r316981376@nixpkgs.nixlore.dev>
In-Reply-To: <72212@nixpkgs.nixlore.dev>
References: <72212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72212#pullrequestreview-316981376
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Excuse my late reply. I have tested the submitted PR successfully.

Regarding the test discussion, I would like to note that by default `WITH_TESTS` is `OFF`. So I do not think this cmake flag needs to be added additionally. If you want to add the tests, I am certainly not stopping you. Anyway, the PR looks good for me in the current state.

Reviewed-by: oxzi <oxzi@users.noreply.github.com>

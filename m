From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Wed, 30 Oct 2019 12:29:43 +0000
Message-ID: <62137.r309161230@nixpkgs.nixlore.dev>
In-Reply-To: <62137@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#pullrequestreview-309161230
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks. I updated the two packages, split them into separate commits, cleaned them up a bit and fixed the licenses. The tests were just a false negatives from Python’s test runner trying to run the application for some reason, there are actually no tests.

Did not update to 1.4.1 since it is not on PyPI and only seems to relevant to [Windows](https://github.com/Cimbali/pympress/compare/v1.4.0...v1.4.1). 1.5.0 is still in beta.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>

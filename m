From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flask-restful tests fail broken with aniso8601 >3.0
Date: Wed, 27 Jun 2018 12:17:59 +0000
Message-ID: <42641.c400651292@nixpkgs.nixlore.dev>
In-Reply-To: <42641@nixpkgs.nixlore.dev>
References: <42641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42641#issuecomment-400651292
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use substituteInPlace to rename the test, removing test from the name. That way it won't be recognized as a test.

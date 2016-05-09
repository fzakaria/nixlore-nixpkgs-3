From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris doesn't build because tests fail
Date: Mon, 09 May 2016 22:25:03 +0000
Message-ID: <15314.c218008236@nixpkgs.nixlore.dev>
In-Reply-To: <15314@nixpkgs.nixlore.dev>
References: <15314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15314#issuecomment-218008236
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the problem with this is that the checker never outputs anything, so the tests that expect something (an error message) are the ones that fail.

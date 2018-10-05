From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.33.5 -> 0.33.6
Date: Fri, 05 Oct 2018 19:59:42 +0000
Message-ID: <47880.c427482219@nixpkgs.nixlore.dev>
In-Reply-To: <47880@nixpkgs.nixlore.dev>
References: <47880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47880#issuecomment-427482219
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I guess this will not happen, then. :)

Stupid question, but: would you be able to make a NixOS test that fails with the versions newer than 0.33.3.1? This would make future detection of similar issues much easier. Then maybe leave it disabled by default in the test suite, so that we can merge future updates until this test is fixed?

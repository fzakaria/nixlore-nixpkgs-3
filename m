From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Thu, 20 Feb 2020 16:41:59 +0000
Message-ID: <80379.c589175372@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-589175372
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xflx for flakey python tests, just disable them `pytest -k 'not some_test_which_is_flakey'` unittests are still a good sanity check to ensure the package has compatible dependencies and is working as expected.

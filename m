From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homely: init at 0.15.3
Date: Wed, 14 Nov 2018 17:19:44 +0000
Message-ID: <49054.c438744439@nixpkgs.nixlore.dev>
In-Reply-To: <49054@nixpkgs.nixlore.dev>
References: <49054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49054#issuecomment-438744439
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb asked you to add `doCheck = false;` to the package since we run by default tests for python packages. There are no tests included in the python package. The github release would include tests, but at least some of those require network access: https://github.com/phodge/homely/blob/master/test/test_gitvcs.py

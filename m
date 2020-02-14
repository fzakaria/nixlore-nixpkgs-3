From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imgaug: 0.3.0 -> 0.4.0
Date: Fri, 14 Feb 2020 06:27:45 +0000
Message-ID: <79982.c586117797@nixpkgs.nixlore.dev>
In-Reply-To: <79982@nixpkgs.nixlore.dev>
References: <79982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79982#issuecomment-586117797
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jonringer 
By ignoring only one augmenter file test_imgcorruptlike.py, all other tests are passing without requiring anything extra.
`pytest ./test --ignore=test/augmenters/test_imgcorruptlike.py`
**5031 passed, 4 skipped in 212.86s (0:03:32)**
as compare to ignoring augmenter totally
**1832 passed, 2 skipped in 35.22s**
@CMCDragonkai 
[imgaug_tests.txt](https://github.com/NixOS/nixpkgs/files/4203053/imgaug_tests.txt)

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nilearn: 0.2.5 -> 0.3.1
Date: Mon, 11 Sep 2017 18:47:27 +0000
Message-ID: <29178.c328622512@nixpkgs.nixlore.dev>
In-Reply-To: <29178@nixpkgs.nixlore.dev>
References: <29178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29178#issuecomment-328622512
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably just a flaky test in `sklearn`:

```
py.test -k 'not sklearn.tests.test_multioutput.test_multi_output_classification_partial_fit_parallelism`
```

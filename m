From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wsnsimpy: init at 0.2.5
Date: Sun, 20 Dec 2020 16:01:20 +0000
Message-ID: <75378.c748626186@nixpkgs.nixlore.dev>
In-Reply-To: <75378@nixpkgs.nixlore.dev>
References: <75378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75378#issuecomment-748626186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why could tests of `simpy` be failing? `simpy` is only a dependency of `wsnsimpy`...

I am not sure but this only fails on darwin.

Additonally to that I found the following:
```
docs/topical_guides/real-time-simulations.rst Exception ignored in: <generator object Car.run at 0x109d9f120>                                                                               Traceback (most recent call last):                                                                                                                                                            File "<doctest process_interaction.rst[6]>", line 13, in run                                                                                                                              NameError: name 'simpy' is not defined                                                                                                                                                      F                          [ 10%]
```
But I am going to ignore that for this PR because it is unrelated.

From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycurl test multi_memory_mgmt_test.py fails on 19.09 upgrade
Date: Fri, 27 Dec 2019 09:24:02 +0000
Message-ID: <71975.c569229940@nixpkgs.nixlore.dev>
In-Reply-To: <71975@nixpkgs.nixlore.dev>
References: <71975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71975#issuecomment-569229940
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue: building latest master with ssh connections active and Firefox open failed MemoryMgmtTest and MultiMemoryMgmtTest, while it succeeded with no other open programs except KDE. (Some other tests were also failing, but i forgot to take a note)

People encountering this erratic behavior and fluent in python/flaky could help upstream: https://github.com/pycurl/pycurl/issues/545

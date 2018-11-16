From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy built against buggy OpenBLAS in 18.09 - should we follow numpy builds?
Date: Fri, 16 Nov 2018 08:53:42 +0000
Message-ID: <50407.c439324681@nixpkgs.nixlore.dev>
In-Reply-To: <50407@nixpkgs.nixlore.dev>
References: <50407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50407#issuecomment-439324681
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ilya-kolpakov I never referred to the numpy test suite. I am talking about using an application specific test suite that fits your exact business goals. Such a test suite might contain as a part the numpy test suite, but that's it. 

For example, I would find a working version of numpy and compute your program with thousands of different inputs and make sure that the answers in new candidate production versions match the old ones.

From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.nibabel: 2.3.0 -> 2.3.1
Date: Fri, 09 Nov 2018 04:58:18 +0000
Message-ID: <49976.c437250546@nixpkgs.nixlore.dev>
In-Reply-To: <49976@nixpkgs.nixlore.dev>
References: <49976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49976#issuecomment-437250546
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I submitted an issue upstream inquiring about the failing tests

https://github.com/nipy/nibabel/issues/691

In the mean-time, is there a recommended way to skip tests with Nose? A quick grep looks like most packages do some ad-hoc patching - I thought there might be a nicer way?

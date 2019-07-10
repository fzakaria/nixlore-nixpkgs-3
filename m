From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-tools: 1.14.0 -> 1.15.0
Date: Wed, 10 Jul 2019 07:31:20 +0000
Message-ID: <64483.c509945082@nixpkgs.nixlore.dev>
In-Reply-To: <64483@nixpkgs.nixlore.dev>
References: <64483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64483#issuecomment-509945082
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me, but only after replacing `kubernetes-incubator` with `kubernetes-sigs` in lines 8 and 14. 
Notice that the project was moved to kubernetes-sigs org.

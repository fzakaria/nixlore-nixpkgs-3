From: "jarjee" <jarjee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mongodb: 3.4.10 -> 4.0.12
Date: Tue, 27 Aug 2019 07:42:45 +0000
Message-ID: <40082.c525181616@nixpkgs.nixlore.dev>
In-Reply-To: <40082@nixpkgs.nixlore.dev>
References: <40082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40082#issuecomment-525181616
X-GitHub-Login: jarjee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the most recent openssl update seems to have broken 3_4, but I've now moved all the tests to use a single machine in 211f84c, based off the feedback from @offlinehacker.

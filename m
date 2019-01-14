From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.black: fix build
Date: Mon, 14 Jan 2019 03:08:30 +0000
Message-ID: <53895.c453892938@nixpkgs.nixlore.dev>
In-Reply-To: <53895@nixpkgs.nixlore.dev>
References: <53895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53895#issuecomment-453892938
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that is weird, I can build it on x86_64-linux https://gist.github.com/2f62b7f51aa540ef0653f3cc966b5f90. The tests that fails in ofborg are related to cached results, the only thing that occurs me is to disable those tests

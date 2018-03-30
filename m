From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numpy, scipy: 1.14.1 -> 1.14.2, 1.0 -> 1.0.1
Date: Fri, 30 Mar 2018 16:37:42 +0000
Message-ID: <38127.c377565320@nixpkgs.nixlore.dev>
In-Reply-To: <38127@nixpkgs.nixlore.dev>
References: <38127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38127#issuecomment-377565320
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay.
In case you don't re-use these patches, note that I also removed the explicit `name` attributes and switched  scipy to `fetchPypi`.

From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: Make vulkan library path absolute for >= 435.
Date: Sat, 28 Sep 2019 11:07:27 +0000
Message-ID: <69820.c536177481@nixpkgs.nixlore.dev>
In-Reply-To: <69820@nixpkgs.nixlore.dev>
References: <69820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69820#issuecomment-536177481
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's fine the way it is, the sed is piped to a different file, the original is unchanged. The result is correct, I've checked.

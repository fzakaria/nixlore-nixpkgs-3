From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] omake: update to 0.10.1
Date: Sun, 18 Dec 2016 13:30:07 +0000
Message-ID: <20867.c267821270@nixpkgs.nixlore.dev>
In-Reply-To: <20867@nixpkgs.nixlore.dev>
References: <20867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20867#issuecomment-267821270
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. `teyjus` indeed fails to build. As I don’t understand the error, I’ve reverted two commits such that `teyjus` is kept at the older version and still use `omake-0.9.8.6-rc1`.
